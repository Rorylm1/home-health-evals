# Oplys | Local Harbor tasks

Run a single task from this directory with Harbor 0.22.0 and a Docker-compatible runtime. No registry upload is needed.

    harbor run --path tasks/packet-06 --agent oracle

This smoke test uses a fixed reference fixture. It checks the wiring only. For an evaluation, replace the oracle with a configured agent that supports an isolated environment and scanned PDFs. Keep model credentials, local logs and inputs private. The first Docker build needs access to the base image and Debian packages. Tasks specify no network inside the running container. A host-side agent may still send inputs to its model provider. Choose a fully local model if the documents must stay on the machine.

Run packet-01, packet-05 and packet-06 independently. Compare packet-r and packet-h separately with packet-06. Each agent sees a single PDF and the original prompt with file output instructions. Keep tests and solution outside the agent context. Review the generated review.md against [the scoring guide](../after-running/Scoring.md).

## What the reward means

One means all three fields match the preferred reference exactly. Zero means one or more differ or the answer file was invalid. See fields.json in the verifier logs. This checks only the start date, encounter date and exam page. Grade reasoning and actions separately. A zero can still be a defensible clinical alternative, particularly on 01. The six-point results in the [main README](../README.md) were graded from narrative responses and did not use Harbor.

All five tasks loaded with Harbor 0.22.0. The Python verifiers passed positive and negative fixture checks locally. The container build and end-to-end Harbor runs have not been tested. For evaluation only.
