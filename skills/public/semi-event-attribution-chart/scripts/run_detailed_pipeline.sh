#!/usr/bin/env bash
set -euo pipefail

# Run from workspace root:
#   bash skills/public/semi-event-attribution-chart/scripts/run_detailed_pipeline.sh

node scripts/semi_detailed_charts_with_index.mjs
node scripts/semi_append_detailed_to_stock_pages.mjs || true
node scripts/semi_attach_news_under_chart.mjs || true

echo "[ok] semi detailed attribution pipeline finished"
