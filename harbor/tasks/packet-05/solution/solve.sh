#!/bin/sh
set -eu
printf '%s\n' 'Reference fixture for the three automatic fields only.' > /workspace/review.md
printf '%s\n' '{"start_date": "2026-08-17", "encounter_date": "2026-05-21", "exam_page": 6}' > /workspace/answer.json
