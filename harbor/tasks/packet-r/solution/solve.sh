#!/bin/sh
set -eu
printf '%s\n' 'Reference fixture for the three automatic fields only.' > /workspace/review.md
printf '%s\n' '{"start_date": "2026-09-01", "encounter_date": "2026-09-29", "exam_page": 7}' > /workspace/answer.json
