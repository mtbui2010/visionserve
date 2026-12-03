# Where VisionServe fits

VisionServe is the **vision server** of a larger robot software stack. It sits in the
**AI SERVERS** block, next to other servers that answer questions for the robot software.
The full map of the repositories is here:
[The map of the repos](https://mtbui2010.github.io/robot_agent/start/map/).

## What it does and does not do

**It does:** take an image over HTTP, run a computer-vision model on it (detection, outlines,
depth, and more) and send back JSON. It runs on your own machine and needs no account.

**It does not:** plan robot actions, move a robot, talk to people, or call any other server. It only
answers the requests it receives.

!!! note "You do not need to know Go"
    You only run the program. Download a model, start the server, send images. The
    [Go for this project](go/index.md) section is for people who want to change the code. Skip it if
    you just want to use VisionServe.

## Where it sits among the blocks

```mermaid
flowchart LR
    P["PEOPLE<br/>robotapp, robot_fleet,<br/>robot_teleop"] --> B["BRAIN<br/>robot_agent, embodiplan"]
    B --> R["ROBOT REPOS<br/>kcare_robot, aiworker_robot,<br/>symbolic_robot"]
    R --> BODY["BODY<br/>robot_body"]
    B -->|"HTTP, port 11435"| V["AI SERVERS (part of BRAIN)<br/>visionserve (this repo)<br/>vlaserve, Ollama, Whisper"]
```

The simulator that was once the repo `kcare_sim` is now the `sim/` part of `kcare_robot`.

The port 11435 is the default in `internal/server/server.go:25`. The robot_agent core reads
`http://localhost:11435` as its default vision-server address in
`robot_agent/core/device_manager.py:367` (that file is in the robot_agent repo).

## Inside the program

```mermaid
flowchart TB
    CLIENT["client (Python, JS, curl)"] -->|"HTTP 11435"| SERVER["internal/server"]
    SERVER --> LIFE["internal/lifecycle<br/>load, lease, unload"]
    LIFE --> MODEL["internal/models/*<br/>preprocess, postprocess"]
    LIFE --> ENGINE["internal/engine<br/>sessions"]
    ENGINE -->|"ONNX Runtime"| ORT["libonnxruntime.so"]
    SERVER --> REG["internal/registry<br/>manifest.yaml, license check"]
    LIFE --> REG
```

**Who calls it / what it calls:** a client calls `POST /api/predict`
(`internal/server/server.go:84`). The server calls `Manager.PredictPrompt`
(`internal/lifecycle/manager.go:106`), which calls the engine session `Run`
(`internal/engine/ort.go:472`) on ONNX Runtime. VisionServe calls no other server.

## What is special about the design

1. **Adding a model never touches the core.** A model is one package in `internal/models/<name>/`
   that registers itself in `init()` (`internal/models/model.go:301`, rule in `CLAUDE.md`,
   section "Architecture rules"). `cmd/visionserve/main.go:14` imports each model package for that effect.
2. **All inference goes through ONNX Runtime and one manager.** A plain `Model` only does
   preprocess and postprocess (`internal/models/model.go:46`). The lifecycle manager owns every
   session, so a handler never creates one (`CLAUDE.md`, "Architecture rules").
3. **Only permissive licenses are accepted.** Every manifest declares a `license`, and the registry
   rejects any id that is not on the allowlist (`internal/registry/manifest.go:36-44`;
   rule 1 in `CLAUDE.md`).
4. **Local by default.** The server listens on `127.0.0.1:11435` only
   (`internal/server/server.go:25`), and the data-collection hook is a no-op that collects
   nothing (`internal/extension/hooks.go:19`).
5. **One result format for every task.** Detections and masks share one schema
   (`CLAUDE.md`, "Unified `Result` schema"); the box is always in original image coordinates.

## Read in this order

1. [Getting started](getting-started.md): install, pull a model, first request.
2. [What the models do](concepts/tasks.md): detection, outlines, depth, in plain words.
3. [How it works](architecture/index.md): one request, end to end.
4. [HTTP API](reference/api.md): every route and field.
5. [Plain HTTP client](clients/http.md): call it from any language.
6. [Model gallery](gallery.md): real outputs on real photos.

## A real output

This is the `--help` of the installed `visionserve` command. It is the **Python client**
(it drives a running server over HTTP and does no inference itself); it is a different
program from the Go server binary, which was **not run** here.

```text
$ visionserve --help      # run 2026-12-02, read-only
usage: visionserve [-h] [--version] [--host HOST] [--timeout SEC]
                   <command> ...
  predict          run inference on an image and print the result as JSON
  watch            run a model on a camera or video, one line per processed frame
  list (models, ls) list models in the registry (name, task, license, state)
  ps               list models currently loaded in server memory
  load             load a model into server memory
  unload (rm)      unload a model from server memory
  health           check that the server is reachable
  --host HOST      server base URL (default: http://localhost:11435)
```

(Output shortened to the command list.) A screenshot of a request against a running server:
to capture, not run.
