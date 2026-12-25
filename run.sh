pip -q install -e ".[dev]" 2>&1 | grep -v notice || true
N=$(git rev-parse HEAD)
for c in $N 96570cc $N 96570cc $N 96570cc; do git checkout -q $c -- src; echo "$c"; pytest -q tests/test_skillshield.py -k "test_locating_the_snippets_stays_fast_on_a_text_that_matches_everywhere" --durations=1 2>&1 | grep -E "call|passed|failed"; done
