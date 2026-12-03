---
hide:
  - toc
---

# Where VisionServe fits

In the body, this repo is part of **Understanding**: it makes sense of what the eyes see. It is
**not** the eyes. The [eyes](https://mtbui2010.github.io/robot_agent/start/body/#eyes) are the
cameras and sensors on the robot; VisionServe receives a picture and says what is in it.

## What it does and does not do

**It does:** take an image over HTTP, run a computer-vision model on it (detection, outlines,
depth, and more) and send back JSON. It runs on your own machine and needs no account.

**It does not:** plan robot actions, move a robot, talk to people, or call any other server. It only
answers the requests it receives.

!!! note "You do not need to know Go"
    You only run the program. Download a model, start the server, send images. The
    [Go for this project](go/index.md) section is for people who want to change the code. Skip it if
    you just want to use VisionServe.

## The part of the body

The repos of this system are drawn as one body. The highlighted block is where VisionServe lives.
Click any block to read about it on the central page,
[the robot as a body](https://mtbui2010.github.io/robot_agent/start/body/).

<figure style="overflow-x:auto"><svg class="fd" role="img" aria-label="The robot as a body" width="770" height="233.2" viewBox="0 0 770 233.2"><defs><marker id="arr" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" class="ah"/></marker></defs><text class="hd" x="10" y="20">SENSES</text><text class="hd" x="166" y="20">BRAIN</text><text class="hd" x="330" y="20">NERVES</text><text class="hd" x="488" y="20">SKILLS</text><text class="hd" x="646" y="20">BODY</text><path class="edge" d="M122,68.0 C144.0,68.0 144.0,68.0 166,68.0" marker-end="url(#arr)"/><rect class="lbg" x="128.6" y="59.0" width="30.8" height="16" rx="3"/><text class="lab" x="144.0" y="71.0" text-anchor="middle">asks</text><path class="edge" d="M226.0,97.5 L226.0,154.2" marker-end="url(#arr)"/><rect class="lbg" x="202.2" y="116.85" width="55.6" height="16" rx="3"/><text class="lab" x="230.0" y="128.85" text-anchor="middle">consults</text><path class="edge" d="M286,68.0 C308.0,68.0 308.0,68.0 330,68.0" marker-end="url(#arr)"/><rect class="lbg" x="286.4" y="59.0" width="43.2" height="16" rx="3"/><text class="lab" x="308.0" y="71.0" text-anchor="middle">orders</text><path class="edge" d="M444,68.0 C466.0,68.0 466.0,68.0 488,68.0" marker-end="url(#arr)"/><rect class="lbg" x="447.5" y="59.0" width="37.0" height="16" rx="3"/><text class="lab" x="466.0" y="71.0" text-anchor="middle">calls</text><path class="edge" d="M545.0,97.5 L545.0,161.7" marker-end="url(#arr)"/><rect class="lbg" x="533.6" y="120.6" width="30.8" height="16" rx="3"/><text class="lab" x="549.0" y="132.6" text-anchor="middle">uses</text><path class="edge dash" d="M602,68.0 C624.0,68.0 624.0,68.0 646,68.0" marker-end="url(#arr)"/><rect class="lbg" x="611.7" y="59.0" width="24.6" height="16" rx="3"/><text class="lab" x="624.0" y="71.0" text-anchor="middle">sim</text><path class="edge" d="M703.0,97.5 L703.0,161.7" marker-end="url(#arr)"/><rect class="lbg" x="694.7" y="120.6" width="24.6" height="16" rx="3"/><text class="lab" x="707.0" y="132.6" text-anchor="middle">has</text><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#senses"><title>Senses, voice: details</title><rect class="nb " x="10" y="38.5" width="112" height="59" rx="6"/><text class="t" x="66.0" y="57.5" text-anchor="middle">Senses, voice</text><text class="s" x="66.0" y="72.5" text-anchor="middle">robotapp</text><text class="s" x="66.0" y="87.5" text-anchor="middle">talks to people</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#brain"><title>Brain: details</title><rect class="nb " x="166" y="38.5" width="120" height="59" rx="6"/><text class="t" x="226.0" y="57.5" text-anchor="middle">Brain</text><text class="s" x="226.0" y="72.5" text-anchor="middle">robot_agent</text><text class="s" x="226.0" y="87.5" text-anchor="middle">commands</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#understanding"><title>Understanding: details</title><rect class="nb new" x="166" y="154.2" width="120" height="74" rx="6"/><text class="t" x="226.0" y="173.2" text-anchor="middle">Understanding</text><text class="s" x="226.0" y="188.2" text-anchor="middle">embodiplan</text><text class="s" x="226.0" y="203.2" text-anchor="middle">vision, language,</text><text class="s" x="226.0" y="218.2" text-anchor="middle">speech servers</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#nerves"><title>Nerves: details</title><rect class="nb " x="330" y="38.5" width="114" height="59" rx="6"/><text class="t" x="387.0" y="57.5" text-anchor="middle">Nerves</text><text class="s" x="387.0" y="72.5" text-anchor="middle">robot_agent</text><text class="s" x="387.0" y="87.5" text-anchor="middle">bus, connections</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#skills"><title>Skills: details</title><rect class="nb " x="488" y="38.5" width="114" height="59" rx="6"/><text class="t" x="545.0" y="57.5" text-anchor="middle">Skills</text><text class="s" x="545.0" y="72.5" text-anchor="middle">kcare_robot</text><text class="s" x="545.0" y="87.5" text-anchor="middle">aiworker_robot</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#vla"><title>VLA skill: details</title><rect class="nb " x="488" y="161.7" width="114" height="59" rx="6"/><text class="t" x="545.0" y="180.7" text-anchor="middle">VLA skill</text><text class="s" x="545.0" y="195.7" text-anchor="middle">vlaserve</text><text class="s" x="545.0" y="210.7" text-anchor="middle">practised motion</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#body"><title>Body frame: details</title><rect class="nb " x="646" y="38.5" width="114" height="59" rx="6"/><text class="t" x="703.0" y="57.5" text-anchor="middle">Body frame</text><text class="s" x="703.0" y="72.5" text-anchor="middle">robot_body</text><text class="s" x="703.0" y="87.5" text-anchor="middle">limits, reflexes</text></a><a class="blk" href="https://mtbui2010.github.io/robot_agent/start/body/#eyes"><title>Eyes: details</title><rect class="nb " x="646" y="161.7" width="114" height="59" rx="6"/><text class="t" x="703.0" y="180.7" text-anchor="middle">Eyes</text><text class="s" x="703.0" y="195.7" text-anchor="middle">cameras and</text><text class="s" x="703.0" y="210.7" text-anchor="middle">sensors</text></a></svg></figure>

[Understanding](https://mtbui2010.github.io/robot_agent/start/body/#understanding) also holds
`embodiplan` (it thinks out a plan) and the language and speech servers, Ollama and speaches.
`vlaserve` is a different server: it belongs to the
[VLA skill](https://mtbui2010.github.io/robot_agent/start/body/#vla), which turns camera pictures
and a command straight into motion.

**How a picture gets here.** The robot software connects to VisionServe over HTTP, on port 11435
by default
([`server.go:25`](https://github.com/mtbui2010/visionserve/blob/fbb64b8/internal/server/server.go#L25)).
`robot_agent` uses the same default address
([`device_manager.py:367`](https://github.com/mtbui2010/robot_agent/blob/c38f6b3/robot_agent/core/device_manager.py#L367)).
A robot's [skills](https://mtbui2010.github.io/robot_agent/start/body/#skills) then send it camera
pictures. For example, `kcare_robot` asks it to detect objects
([`_recognition_helpers.py:562`](https://github.com/mtbui2010/kcare_robot/blob/4d8c55c/kcare_robot/skills/_recognition_helpers.py#L562)).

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

Back to [the robot as a body](https://mtbui2010.github.io/robot_agent/start/body/).
