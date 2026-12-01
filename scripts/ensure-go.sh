#!/usr/bin/env bash
# scripts/ensure-go.sh [find|ensure|cc]   locate or install the Go toolchain (and a C compiler for cgo).
# find   prints the path of the go binary on stdout (falls back to plain `go`); never installs.
# ensure does the same, but first creates the conda env when no usable Go exists (AUTO_INSTALL=1),
#        and adds a C compiler to it when there is none (yalue/onnxruntime_go needs cgo, and Go
#        silently turns cgo off without a compiler).
# cc     prints a C compiler for cgo: a system gcc/cc, else the conda one in the env.
#
# Choice, in order (same words as kcare_sim's `make install`):
#   GO=/path/to/go     use exactly this binary (handled by the Makefile)
#   USE_CURRENT=1      use the `go` on PATH now; never creates anything
#   GO_ENV=name        conda env that holds Go (default: go); reused when it exists
#   a system `go` 1.22.x (GO_VERSION) on PATH is reused; else the conda env is created
# AUTO_INSTALL=0 turns the creation off. Nothing here uses sudo.
set -euo pipefail

MODE=${1:-find}
GO_ENV=${GO_ENV:-go}
GO_VERSION=${GO_VERSION:-1.22}
USE_CURRENT=${USE_CURRENT:-0}
AUTO_INSTALL=${AUTO_INSTALL:-1}
TAG="[visionserve:go]"

# True when the go binary given as $1 is the pinned GO_VERSION (1.22.x: the CI/Docker version; the
# golden outputs of the preprocess tests are bit-identical only on it, Go 1.27 moved 11 of them).
go_is_pinned_version() {
  case "$("$1" env GOVERSION 2>/dev/null)" in "go$GO_VERSION"|"go$GO_VERSION".*) return 0 ;; *) return 1 ;; esac
}

# Folder of the conda install (empty when conda/mamba is missing).
conda_base() {
  local c
  c=${CONDA_EXE:-$(command -v conda mamba 2>/dev/null | head -n 1)} # same lookup as kcare_sim
  [ -n "$c" ] && "$c" info --base 2>/dev/null
}

BASE=$(conda_base || true)
ENV_GO=${BASE:+$BASE/envs/$GO_ENV/bin/go}
SYS_GO=$(command -v go 2>/dev/null || true)

# C compiler for cgo: a system one, else the conda gcc inside the env (empty when none).
find_cc() {
  local sys conda_cc=""
  sys=$(command -v gcc cc 2>/dev/null | head -n 1 || true)
  if [ -n "$BASE" ]; then
    conda_cc=$(ls "$BASE/envs/$GO_ENV/bin/"*-conda-linux-gnu-gcc 2>/dev/null | head -n 1 || true)
  fi
  echo "${sys:-$conda_cc}"
}

# True when the env's go builds with cgo on (the conda `go` package is the no-cgo build; `go-cgo` is not).
env_go_has_cgo() {
  [ "$(CC=$(find_cc) "$ENV_GO" env CGO_ENABLED 2>/dev/null)" = 1 ]
}

# Create the conda env with Go when none is usable, or add a C compiler to it when cgo has none.
install_into_env() {
  [ "$AUTO_INSTALL" = 1 ] || { echo "$TAG missing Go $GO_VERSION or a C compiler; run: conda create -n $GO_ENV -c conda-forge 'go-cgo=$GO_VERSION' gcc_linux-64 (or AUTO_INSTALL=1, or GO=/path/to/go)" >&2; exit 1; }
  [ -n "$BASE" ] || { echo "$TAG no conda/mamba to install into; install Go $GO_VERSION and gcc yourself, or set GO=/path/to/go" >&2; exit 1; }
  local conda_bin gcc_pkg=gcc_linux-64
  conda_bin=$(command -v mamba || command -v conda || echo "${CONDA_EXE:-}")
  [ "$(uname -m)" = x86_64 ] || gcc_pkg=gcc_linux-aarch64
  if [ -x "$ENV_GO" ]; then
    echo "$TAG switching conda env '$GO_ENV' to go-cgo + $gcc_pkg (cgo needs a C compiler)" >&2
    "$conda_bin" install -y -q -n "$GO_ENV" -c conda-forge "go-cgo=$GO_VERSION" "$gcc_pkg" >&2
  else
    echo "$TAG creating conda env '$GO_ENV' with Go $GO_VERSION and $gcc_pkg (conda-forge)" >&2
    "$conda_bin" create -y -q -n "$GO_ENV" -c conda-forge "go-cgo=$GO_VERSION" "$gcc_pkg" >&2
  fi
}

if [ "$MODE" = cc ]; then find_cc; exit 0; fi

# Pick the go binary: 1. USE_CURRENT (never creates), 2. the conda env, 3. a new-enough system go.
GO_BIN=""
if [ "$USE_CURRENT" = 1 ]; then
  [ -n "$SYS_GO" ] || { echo "$TAG USE_CURRENT=1 but no go on PATH (drop USE_CURRENT to let make create the '$GO_ENV' env)" >&2; exit 1; }
  GO_BIN=$SYS_GO
elif [ -n "$ENV_GO" ] && [ -x "$ENV_GO" ]; then
  GO_BIN=$ENV_GO
elif [ -n "$SYS_GO" ] && go_is_pinned_version "$SYS_GO"; then
  GO_BIN=$SYS_GO
fi

if [ "$MODE" = ensure ] && [ "$USE_CURRENT" != 1 ]; then
  # Go missing, or the conda go has no C compiler to use: install what is missing into the env.
  if [ -z "$GO_BIN" ] || { [ "$GO_BIN" = "$ENV_GO" ] && ! env_go_has_cgo; }; then
    install_into_env
    GO_BIN=$ENV_GO
  fi
fi
echo "${GO_BIN:-${SYS_GO:-go}}"
