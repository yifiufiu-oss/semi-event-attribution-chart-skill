---
name: semi-event-attribution-chart
description: Build US-listed semiconductor equipment event-to-price attribution outputs with chart overlays and evidence lists. Use when user asks to (1) align events to stock price moves, (2) overlay an industry index (SOXX/SMH), (3) create annotated charts with numbered events, (4) place news/evidence under each chart, or (5) publish chart+event summaries to Notion.
---

# Semi Event Attribution Chart

Generate a decision-ready chart pack for ASML/AMAT/LRCX/KLAC/TOELY/ATEYY from 2020-now:
- stock price line + industry index line
- numbered event markers on chart
- event/news list under each chart (with source URLs)

## Quick Start

From workspace root:

```bash
# 1) Generate detailed charts (quarterly ticks + SOXX overlay + Top15 events)
node scripts/semi_detailed_charts_with_index.mjs

# 2) (Optional) Append detailed charts/news into each per-ticker Top page
node scripts/semi_append_detailed_to_stock_pages.mjs

# 3) (Optional) Put Top10 news directly under each chart block
node scripts/semi_attach_news_under_chart.mjs
```

## Workflow

### 1) Prerequisites check

- Ensure price/event files exist:
  - `data/semi-us/price/*.csv`
  - `data/semi-us/matched_events.jsonl`
- Ensure Notion token exists in `.env` if publishing to Notion.

### 2) Generate aligned charts

Use `scripts/semi_detailed_charts_with_index.mjs`:
- pulls SOXX ETF historical data (`assetclass=etf`) if missing
- aligns per-ticker price timeline with index timeline
- normalizes both series to 100 at start date
- adds denser time ticks (quarterly)
- selects TopN events by `|T+5| * source_priority`
- renders labels as `rank-ABBR` (e.g., `3-POL`)
- uploads chart images and writes a Notion summary page

### 3) Publish evidence/news under chart

Use either:
- `scripts/semi_append_detailed_to_stock_pages.mjs` to append detailed chart + Top15 events to each ticker page
- `scripts/semi_attach_news_under_chart.mjs` to enforce "chart first, news list directly below"

### 4) Report back to user (concise)

Always include:
- what changed (time ticks, index overlay, event count)
- where to view (Notion link)
- evidence policy (source URLs attached)
- risk policy (low-frequency throttled fetch)

## Event Label Conventions

- `EARN` = earnings filing/update
- `POL` = policy/regulatory
- `GUID` = guidance/expectation
- `DEMD` = demand/order/capacity
- `TECH` = technology/product
- `NEWS` = general market/industry news

## Source Priority (for event ranking)

High → low:
1. SEC
2. BIS / White House
3. GDELT / other news

Use this ordering to reduce noise and keep key events visible.

## Low-Risk Fetching Rule

When extending data collection, keep low-frequency mode:
- single-thread per source
- random delays
- low retries

Do not switch to aggressive concurrent scraping unless user explicitly requests it.

## References

- Detailed output schema & interpretation: `references/output-schema.md`
- Evidence quality and attribution notes: `references/evidence-rules.md`
