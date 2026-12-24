#!/bin/sh
set -eu
printf '%s\n' 'Reference fixture for the three automatic fields only.' > /workspace/review.md
printf '%s\n' '{"start_date": "2026-06-16", "encounter_date": "2026-06-15", "exam_page": 17}' > /workspace/answer.json
