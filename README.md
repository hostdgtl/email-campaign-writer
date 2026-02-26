# Email Campaign Writer

A Claude Code skill that writes email marketing campaigns and drafts the email design in Figma. Produces copy in the client's brand voice, with narrative-driven openings that hook before they sell, then creates the visual email template via Figma MCP.

## What It Does

1. **Loads a brand voice** — Pulls the client's stored voice profile for consistent tone
2. **Clarifies the brief** — Campaign type, audience, offer, sequence length, tone adjustments
3. **Plans the sequence** — Maps the email arc (teaser, launch, reminder) with timing and emotional progression
4. **Writes the copy** — Subject lines (A/B ready), preview text, narrative opening, bridge, CTA, sign-off
5. **Designs in Figma** — Drafts the email template via Figma MCP with brand colours, typography, and layout
6. **Falls back gracefully** — If Figma MCP isn't connected, outputs a detailed design spec document instead

## Requirements

- [Claude Code](https://claude.ai/claude-code) (this is a Claude Code skill)
- [Brand Voice skill](https://github.com/hostdgtl/brand-voice) — loaded first for voice consistency
- **Figma Remote MCP** (optional but recommended) — enables direct HTML-to-Figma design capture. Without it, the agent outputs a design spec document instead and offers to walk you through installation.

Install Figma Remote MCP:
```bash
# User level (all projects)
claude mcp add --transport http figma-remote https://mcp.figma.com/mcp

# Or project level (this repo only)
claude mcp add --transport http figma-remote https://mcp.figma.com/mcp -s project
```

No Python dependencies. This skill runs entirely within Claude Code.

## Setup

```bash
bash scripts/setup.sh
```

This checks for Figma MCP and the brand-voice skill. To add Figma MCP:

**Option A — Remote MCP (read + context):**
```bash
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

**Option B — Talk to Figma MCP (read + write):**
```json
{
  "mcpServers": {
    "ClaudeTalkToFigma": {
      "command": "npx",
      "args": ["-p", "claude-talk-to-figma-mcp@latest", "claude-talk-to-figma-mcp-server"]
    }
  }
}
```

## Usage

### Inside Claude Code (recommended)

Trigger with natural language:
- "Draft an email for [client]"
- "Write a Mother's Day email campaign"
- "Create a 3-email welcome series"
- "Design an email for our new product launch"

Or use the slash command: `/email-first-draft`

### Common Campaign Patterns

**Promotional / Sale (3-email):**
1. Teaser (Day 1) — Curiosity, no offer yet
2. Launch (Day 3) — Reveal the offer, lead with story
3. Last chance (Day 5-7) — Gentle urgency

**Product Launch (3-email):**
1. Anticipation (Day -3) — Something new is coming
2. Reveal (Day 0) — The product story
3. Proof (Day 3) — Reviews, results, education

**Welcome Series (4-email):**
1. Welcome (Immediate) — Who we are, what to expect
2. Story (Day 2) — Origin, values, differentiation
3. Value (Day 5) — Best-sellers, tips, education
4. Convert (Day 8) — Soft first-purchase nudge

## Email Copy Structure

Every email follows this anatomy:

| Section | Description |
|---------|-------------|
| **Subject Line** | 6-10 words, under 50 chars. Always 2 options (A/B ready) |
| **Preview Text** | 40-90 chars. Complements the subject, never repeats it |
| **Salutation** | From the client's brand profile |
| **Narrative Opening** | Story-driven hook — the reader shouldn't know what's being sold yet |
| **Bridge** | Seamless transition from story to product/offer |
| **Product / Offer** | Clear but warm. Sensory language. Never urgent or shouty |
| **CTA** | One per email. Soft but clear. "Explore the collection", not "BUY NOW" |
| **Sign-off** | From the client's brand profile |

## Figma Design Specs

When designing in Figma, the skill uses these defaults:

| Element | Spec |
|---------|------|
| Email width | 600px |
| Headings | Brand font, 24-28px |
| Body text | Brand font, 16px, line-height 1.5 |
| CTA button | Accent colour, 16px+ font, 16px x 32px padding, 44px min tap target |
| Section spacing | 20-30px |
| Side padding | 40px |

## Included Resources

| File | Purpose |
|------|---------|
| `assets/email-design-spec.md` | Fallback design spec template (when Figma MCP is unavailable) |
| `references/email-best-practices.md` | Copy length guidelines, send timing, subject line formulas, responsive tips |

## How It Works

- Requires the [brand-voice](https://github.com/hostdgtl/brand-voice) skill loaded first for voice consistency
- Narrative openings are written like magazine column openers — engaging before they sell
- Each email in a sequence builds on the previous one, never repeats
- Subject lines always come in pairs for A/B testing
- CTAs are invitations, never demands
- Figma designs follow brand colour, typography, and spacing from the client profile
- When Figma MCP is unavailable, produces a complete design spec with hex values, font sizes, and layout structure

## License

MIT