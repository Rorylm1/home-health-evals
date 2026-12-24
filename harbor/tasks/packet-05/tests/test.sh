#!/bin/sh
set -eu
python3 -I /tests/verify.py /workspace/answer.json /logs/verifier
