# Email Marketing Best Practices — Reference

Quick-reference for common patterns. Read when you need to make a design or copy decision.

## Copy Length by Email Type

| Type | Ideal word count | Notes |
|------|------------------|-------|
| Promotional | 100-200 | Get to the offer fast after the narrative hook |
| Product launch | 200-350 | Room for story and sensory detail |
| Welcome | 150-250 | Warm but don't overwhelm |
| Newsletter | 300-500 | Multiple sections, scannable |
| Win-back | 80-150 | Short and personal |
| Transactional | 50-100 | Functional, warm but brief |

## Send Timing (General Guidelines)

| Day | Best for |
|-----|----------|
| Tuesday | Highest open rates across most industries |
| Wednesday | Strong for B2B and considered purchases |
| Thursday | Good for weekend-oriented content |
| Saturday | Surprisingly strong for lifestyle/D2C brands |
| Monday / Friday | Lower performance on average — use for less critical sends |

| Time | Notes |
|------|-------|
| 9-10am | Morning inbox check |
| 1-2pm | Post-lunch browse |
| 7-8pm | Evening wind-down (strong for lifestyle brands) |

These are starting points. The client's own data always wins over general benchmarks.

## Subject Line Formulas

| Formula | Example |
|---------|---------|
| **Question** | "When did you last take five minutes for yourself?" |
| **Curiosity gap** | "The one thing we've been working on all year" |
| **Direct benefit** | "Softer hands in 7 days" |
| **Personal** | "A little something, just for you" |
| **Storytelling** | "It started with a river in Ireland" |
| **Seasonal** | "Give her something she'll actually use" |
| **Social proof** | "Why 10,000 people switched this month" |

## Email Design Patterns

### Single Column (Recommended Default)
Best for readability, mobile rendering, and most email clients. Use for 90% of emails.

### Inverted Pyramid
Wide hero → narrower body text → single CTA button. Funnels attention to the action.

### Z-Pattern
Hero image → supporting text → product grid → CTA. Good for multi-product emails.

### Card Layout
Stacked content cards with clear visual separation. Good for newsletters with multiple stories.

## Responsive Considerations

- **600px max width** — renders cleanly across all major email clients
- **Single column** — no media queries needed, works everywhere
- **System fonts as fallbacks** — not every client loads custom fonts
- **Images:** always include alt text, use `display: block` to prevent gaps
- **CTA buttons:** use bulletproof buttons (HTML table-based, not image-based)
- **Dark mode:** test contrast, provide dark-mode-safe colours where possible

## Deliverability Tips

- Keep image-to-text ratio balanced (not all images, not all text)
- Avoid spam trigger words in subject lines: "free", "act now", "limited time", "guaranteed"
- Include plain text version
- Authenticate with SPF, DKIM, DMARC
- Clean list regularly — remove bounces and inactive subscribers
- Warm up new sending domains gradually
