---
name: email-campaign-writer
description: Agent that writes email marketing campaigns and drafts the email design in Figma. Produces copy in the client's brand voice and creates the visual email template via Figma MCP. Runs in Claude Code. Use this agent whenever the user asks to write an email, draft a campaign, create a newsletter, build an email sequence, design an email template, or produce any email marketing content. Triggers include "draft email", "/draft-email", "email campaign", "newsletter", "welcome series", "email sequence", "Klaviyo email", "Mother's Day email", "Black Friday emails", "design an email", or any request involving email copy or email template design. Loads the brand-voice skill first for tone consistency.
---

# Email Campaign Writer — Agent

Produces campaign-ready email marketing: writes the copy in the client's brand voice, then drafts the email template design in Figma via MCP. Runs in Claude Code.

## Dependencies

1. **brand-voice skill** — Must be loaded before writing any copy.
2. **Figma MCP** — For drafting email template designs. Two options:
   - **Figma Remote MCP** (read + design context): `claude mcp add --transport http figma https://mcp.figma.com/mcp`
   - **Claude Talk to Figma MCP** (read + write — can create/modify designs): `npx -p claude-talk-to-figma-mcp@latest claude-talk-to-figma-mcp-server`

If Figma MCP isn't connected, the agent produces copy + a detailed design spec document the user can implement manually.

## Architecture

```
email-campaign-writer/
├── SKILL.md                        ← You are here (orchestration)
├── scripts/
│   └── setup.sh                    ← Dependency + MCP check
├── assets/
│   └── email-design-spec.md        ← Fallback template when no Figma
└── references/
    └── email-best-practices.md     ← Email design/copy patterns
```

---

## Workflow

```
1. LOAD CLIENT   →  Load brand voice profile
2. BRIEF         →  Clarify campaign type, audience, offer, sequence
3. PLAN          →  Map email sequence arc (if multi-email)
4. WRITE         →  Draft copy for each email
5. DESIGN        →  Draft email template in Figma via MCP
6. DELIVER       →  Present copy + Figma link for review
```

---

## Step 1 — Load Client Voice

1. Check if a client profile is loaded.
2. If not: *"Which company are we writing emails for?"*
3. Load via brand-voice skill.
4. If no profile exists, offer to onboard first.

---

## Step 2 — Clarify the Brief

Confirm these details. Skip anything already covered.

| Detail | Question |
|--------|----------|
| **Campaign type** | Promo, launch, seasonal, nurture, welcome, win-back, newsletter? |
| **Single or sequence?** | How many emails? Over what timeframe? |
| **Audience segment** | Full list, VIPs, new subscribers, lapsed, specific segment? |
| **Products / services** | Anything specific to feature? |
| **Offer details** | Discount, bundle, promotion? Terms? |
| **Key message** | One thing the reader must take away? |
| **CTA** | What action should the reader take? |
| **Tone adjustments** | Any shift from standard brand voice? |
| **Figma location** | Which file/page? Existing template to build from? |

---

## Step 3 — Plan the Sequence

For multi-email campaigns, map the arc first:

| Email # | Timing | Purpose | Emotional Arc | Key Message |
|---------|--------|---------|---------------|-------------|

### Common Patterns

**Promotional / Sale (3-email):**
1. **Teaser** (Day 1) — Curiosity. Hint at what's coming, no offer yet.
2. **Launch** (Day 3) — Excitement. Reveal the offer, lead with story.
3. **Last chance** (Day 5-7) — Gentle urgency. "Our offer wraps up tonight."

**Product Launch (3-email):**
1. **Anticipation** (Day -3) — Something new is coming.
2. **Reveal** (Day 0) — The product story, inspiration, sensory detail.
3. **Proof** (Day 3) — Reviews, results, deeper education.

**Welcome Series (4-email):**
1. **Welcome** (Immediate) — Who we are, what to expect.
2. **Story** (Day 2) — Origin, values, what makes us different.
3. **Value** (Day 5) — Best-sellers, tips, education.
4. **Convert** (Day 8) — Soft first-purchase nudge.

Each email builds on the previous one — never repeats the same message.

---

## Step 4 — Write the Copy

### Email Structure

Every email follows this anatomy:

#### 1. Subject Line
- 6-10 words. Under 50 characters.
- Intriguing but honest. Curiosity without clickbait.
- On-brand tone.
- **Always provide 2 options** (A/B test ready).

Good: "A little something, just for you" / "Made by hand. Meant for you."
Bad: "🔥 MASSIVE SALE 🔥" / "You won't believe this deal"

#### 2. Preview Text
- 40-90 characters. Complements the subject, never repeats it.

#### 3. Salutation
Use the client's salutation from their brand profile. If none, ask.

#### 4. Narrative Opening
This is the critical differentiator. The first paragraph must be a narrative-style hook — engaging, story-driven, pulling the reader in before they know it's marketing.

It should:
- Set a scene, pose a thought, or observe something about life
- Feel intelligent and slightly literary, never pretentious
- Connect naturally (but not immediately) to the product or campaign
- Be 2-4 sentences maximum

Write it as if it were the opening paragraph of a magazine column. The reader shouldn't know what's being sold until the bridge.

#### 5. Bridge to Product / Offer
Seamless transition. The story leads to the product, not the other way around. One thought flowing into the next.

#### 6. Product / Offer Details
Clear but warm. Sensory language for products. For offers, clear terms but inviting tone. Never urgent or shouty.

#### 7. Call to Action
One primary CTA per email. Soft but clear. Match the client's vocabulary.

Invite: "Explore the collection" / "Discover your perfect match"
Never: "BUY NOW" / "HURRY" / "DON'T MISS OUT"

#### 8. Sign-off
Use the client's sign-off from their brand profile.

### Copy Output Format

```
EMAIL [n] of [total]

SUBJECT LINE A: [option A]
SUBJECT LINE B: [option B]
PREVIEW TEXT: [40-90 chars]
SEND TIMING: [e.g., "Day 1 — Tuesday morning"]
SEGMENT: [target audience]

---

[Salutation]

[Narrative opening]

[Bridge to product/offer]

[Product/offer details]

[CTA]

[Sign-off]

---

DESIGN NOTES: [Hero image concept, layout preferences, colour emphasis,
any visual elements for the Figma draft]
```

Present all copy to the user for approval before designing.

---

## Step 5 — Design in Figma

Once copy is approved, draft the email template in Figma via MCP.

### How the Figma capture pipeline works

The Figma Remote MCP doesn't create designs from scratch — it captures rendered web pages and converts them into Figma layers. The workflow:

1. **Build the email as HTML.** Write a styled HTML file with all layout, fonts, colours, and spacing from the brand guidelines. This is the design step — the browser is the canvas.
2. **Serve it locally.** Start a local HTTP server (e.g., `npx http-server . -p 8765`) so the page is accessible at `http://localhost:8765/filename.html`. File URLs (`file://`) are not supported.
3. **Inject the capture script.** Temporarily add this to the HTML `<head>`:
   ```html
   <script src="https://mcp.figma.com/mcp/html-to-design/capture.js" async></script>
   ```
4. **Call `generate_figma_design`** via Figma MCP to get a `captureId`, then open the page in the browser with the capture hash parameters. The MCP tool returns the exact URL format needed.
5. **Poll for completion.** Call `generate_figma_design` with the `captureId` every 5 seconds until status is `completed`. The response includes a Figma claim URL.
6. **Clean up.** Remove the capture script from the HTML. Present the Figma link to the user.

For multi-email sequences, capture the first email as a new file, then use `outputMode: 'existingFile'` with the returned `fileKey` for subsequent emails — each gets its own `captureId` but lands in the same Figma file.

### 5a. Locate the Workspace
Ask which Figma file and page. Check for existing email templates or brand components.

### 5b. Check for Brand Guidelines
Search `references/` for brand guidelines, style guides, or design specs. Extract:
- Brand colours (hex values)
- Typography (font families, sizes, weights)
- Logo usage rules
- Existing email design patterns or templates

Use these as the foundation for the email design. If no brand guidelines exist in `references/`, ask the user for colour, font, and logo details before proceeding.

### 5c. Create the Email Frame
Standard email width: **600px**.

Setup:
- Background colour from brand palette
- Max width 600px
- Padding: 40px sides, 30px top/bottom

### 5d. Build the Layout

Section by section, top to bottom:

| Section | Content | Design Notes |
|---------|---------|--------------|
| **Header** | Logo + optional pre-header | Centred or left-aligned per brand. Compact. |
| **Hero** | Hero image or banner | Full-width. Image placeholder with concept note. |
| **Opening** | Salutation + narrative | Brand font. Generous line height. 16px+ body. |
| **Body** | Bridge + product/offer | Product images inline if applicable. Short paragraphs. |
| **CTA** | Primary button | Brand accent colour. Min 44px tap target. Clear label. |
| **Footer** | Sign-off + legal | Smaller font. Muted colour. Unsubscribe + address. |

### 5e. Apply Brand Styles

| Element | Spec |
|---------|------|
| **Headings** | Brand font, 24-28px |
| **Body text** | Brand font, 16px, line-height 1.5 |
| **Colours** | Background, text, CTA, accent — all from client profile |
| **Images** | Placeholders with descriptive notes |
| **Section spacing** | 20-30px between sections |
| **CTA button** | Accent colour, contrasting text, 16px+ font, 16px × 32px padding minimum |

### 5f. Name the Frames
```
[Campaign] — Email [n] — [Purpose]
e.g., "Mothers Day — Email 2 — Launch"
```

### 5g. Multi-Email Sequences
Each email = separate frame, same Figma page. Visual consistency across the sequence with subtle evolution:
- **Teaser:** More atmospheric, less product-heavy
- **Launch:** Hero product imagery, clear offer
- **Reminder:** Simpler layout, CTA-focused

### 5h. When Figma MCP Is Unavailable

If Figma MCP is not connected, flag this with the user before falling back:

1. **Inform the user:** *"Figma MCP isn't connected, so I can't draft the design directly in Figma. I'd recommend installing it — it takes about a minute."*
2. **Walk through installation.** Ask the user whether they want it at user level (all projects) or project level (this repo only), then guide them through:
   - **User level:** `claude mcp add --transport http figma-remote https://mcp.figma.com/mcp` — adds to `~/.claude/settings.json`
   - **Project level:** `claude mcp add --transport http figma-remote https://mcp.figma.com/mcp -s project` — adds to `.mcp.json` in the repo root
3. **After installation:** Restart Claude Code, confirm the Figma MCP tools are available, then proceed with Step 5 (design in Figma) as normal.
4. **If the user declines installation:** Proceed without Figma. Produce a design spec document instead using `assets/email-design-spec.md` as the template. Include layout structure, exact colours (hex), typography specs, CTA button specs, hero image concept, section spacing, and mobile considerations.

---

## Step 6 — Deliver

Present the complete package:

1. **Copy** — All emails with subject lines, preview text, body, CTAs.
2. **Figma link** — Direct link to the drafted email frame(s).
3. **Sequence overview** — Arc table with timing and purpose (if multi-email).
4. **Notes** — Decisions made, alternatives considered, recommendations.

---

## Refine Mode

When reviewing existing emails:

1. Load the client's brand voice.
2. Assess: does the narrative opening actually hook?
3. Assess: is the bridge natural or forced?
4. Check copy against brand voice + quality checklist.
5. Check Figma design against brand guidelines + email best practices.
6. Rewrite and/or redesign with reasoning.

---

## Quality Checklist

Every email must pass:

1. **Salutation** — Matches client profile?
2. **Narrative opening** — Genuinely hooks? Feels like a magazine column, not filler?
3. **Bridge** — Story connects naturally to product/offer?
4. **Single CTA** — One primary action per email?
5. **CTA tone** — Invitation, not demand?
6. **Subject lines** — Curious but honest? Two A/B options?
7. **Brand voice** — Consistent throughout?
8. **Sequence arc** — Each email builds, never repeats?
9. **Design** — Figma draft matches brand colours, fonts, spacing?
10. **Mobile-friendly** — Single column, large CTA, readable fonts?
11. **Client checklist** — Passes the client's own quality checks?
