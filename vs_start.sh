#!/bin/bash
# (Re)start the sim's VisionServe on :11435 (host, GPU 0) with the CUDA ONNX Runtime from scripts/gpu-env.sh.
cd ~/trung_workdir/vision_serve
source scripts/gpu-env.sh > serve_11435_env.txt 2>&1
export CUDA_VISIBLE_DEVICES=0
exec bin/visionserve serve --models ./models --addr :11435 --idle-unload-seconds -1 > serve_11435.log 2>&1 < /dev/null
