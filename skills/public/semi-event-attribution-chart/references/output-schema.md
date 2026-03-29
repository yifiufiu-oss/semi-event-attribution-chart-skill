# Output Schema (Semi Event Attribution)

## Chart layer

Per ticker chart includes:
- Blue line: ticker normalized price (base=100)
- Orange line: industry index normalized price (SOXX)
- Marker labels: `rank-ABBR`
- Denser time axis: quarterly ticks

## Event list under chart

Per event row fields:
- `rank`
- `event_date`
- `category_cn`
- `ret_t1`, `ret_t5`, `ret_t20`
- `summary_cn`
- `source_url`

## Notion delivery pattern

Recommended:
1. One combined index page for all 6 tickers
2. Per-ticker detail section: chart + numbered event/news list
3. Keep each event with explicit source URL

## Interpretation checklist

When reporting conclusions:
- Compare stock line vs index line to separate idiosyncratic move from industry beta
- Prioritize events with high source confidence
- Do not claim causality without evidence link
