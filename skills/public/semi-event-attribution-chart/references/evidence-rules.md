# Evidence Rules

## Minimum evidence requirement

Each factual event statement should include:
- source URL
- event date
- matched ticker
- window returns (`T+1/T+5/T+20`)

## Confidence guideline

- High: SEC, BIS, White House
- Medium: mainstream industry/news feeds
- Low: low-authority reposts or ambiguous pages

## Dedup guidance

Avoid duplicate rows by key:
`ticker + event_date + source_url + title`

Limit same-day event count to reduce visual noise when plotting.

## Date semantics (important)

- `event_date`: publication/event timestamp date
- `t0_trade_date`: next tradable market date used for return window
- Plot timestamp can be transformed for rendering; do not mix it with `event_date` in explanations.

## User-facing wording

Prefer:
- "事件后5个交易日上涨/下跌X%"
- "该结论基于来源链接..."
Avoid:
- "必然由该事件导致"
