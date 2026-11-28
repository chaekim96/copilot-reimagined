# One Copilot: product brief

Concept brief for Microsoft AI reimagined: merge the many Copilots into one assistant with one memory, one permission model and one activity log, so people can trust it because they can understand it.

Exported from the working doc on 2026-11-28. Anything marked **TBD** still needs evidence.

| Field | Value |
| --- | --- |
| Product | One Copilot (concept) |
| One-line pitch | One Copilot you learn once, that shows what it knows, asks before it acts, and lets you undo anything. |
| Owner | Chae Kim |
| Stage | Concept, loop 1 |
| Not | An official Microsoft plan. This is an outside concept built from public reporting. |

---

## 1. Discover

**Problem in one sentence:** People can't tell what each Copilot can see or do, so they don't trust any of them with real work.

**Who has it:** Knowledge workers at companies on Microsoft 365, and the IT admins who decide whether to roll Copilot out.

**Evidence it's real:**

1. Copilot ships as many separate products (Windows, Edge, Microsoft 365, GitHub, Dynamics), each with its own settings and memory.
2. Microsoft merged consumer and commercial Copilot under one leader in March 2026, which signals the split was hurting the product ([Microsoft](https://blogs.microsoft.com/blog/2026/03/17/announcing-copilot-leadership-update)).
3. Copilot usage is still modest next to consumer chatbots ([Fortune](https://fortune.com/2026/05/21/microsoft-copilot-ai-openai-satya-nadella-gemini-claude/)).
4. TBD: interviews with 5 IT admins on what blocks a company-wide rollout. My guess is oversharing and audit, but it needs checking.

**What they do today instead:** Use Copilot for low-risk tasks like summaries, avoid letting it act, and paste work into outside chatbots that IT can't see.

### Gate G1: Problem

| Check | Pass? |
| --- | --- |
| Problem fits in one sentence without "and" | Yes |
| A named type of user, not "everyone" | Yes (M365 knowledge workers and their IT admins) |
| At least 3 pieces of evidence | Partly. 3 are public signals; user evidence is TBD |
| You know the current workaround | Yes |

---

## 2. Define

**Hypothesis:** If Copilot is one assistant that shows what it can see, asks before it acts and lets people undo, more people will let it act on real work, measured by the share of weekly users who approve at least one action.

**Primary metric:** Share of weekly active users who approve at least one Act-tier action (edit a file, book a meeting). Chat-only use doesn't count, since it doesn't show trust.

**Supporting metrics:**

- Share of users active in 2 or more apps each week (shows it feels like one product)
- Undo rate on actions (high means it acts wrongly)
- Days from pilot to IT approval for company-wide rollout
- Survey: "I know what Copilot can see and do" (agree, 1 to 5)

**Core flow:**

1. Ask Copilot for something in any app (for example, "move Thursday's review and tell the team").
2. See what it will read, with sources listed.
3. Review the plan: which steps are automatic and which need your OK.
4. Approve, edit or cancel each Act-tier step.
5. Find every action in the activity log, with one-click undo.

**In scope (v1):** one entry point in every app, shared context across apps, the "What Copilot can see" screen, four action tiers, activity log with undo, cited sources, one admin policy set.

**Not doing (v1):** merging personal and work memory, new agent skills, consumer features, model routing changes.

**Risks:**

- **Oversharing.** Copilot sees what the user can see, and many companies share files too widely. Without a cleanup tool, the trust screens are cosmetic.
- **Confirmation fatigue.** Ask too often and people approve without reading.
- **Lost features.** Some app-specific features get cut or delayed when products merge, and the teams that own them will push back.
- **Personal and work data mixing.** One assistant must still keep the two strictly apart.

---

## 3. Design

**Trust principles:** show what it knows, ask before it acts, let people undo, and never go beyond the user's own permissions.

**Action tiers:**

| Tier | Examples | What Copilot does | Who can change it |
| --- | --- | --- | --- |
| Read | Search mail, summarize a file | Runs automatically and cites sources | User can turn sources off |
| Draft | Write a reply, build a slide | Prepares it; nothing is sent or saved | User |
| Act | Edit a shared file, book a meeting | Asks first, then logs it with undo | User, within IT limits |
| High-stakes | Email outside the company, delete, pay | Always asks with a clear confirmation; IT can block it | IT only |

**What the user gets:**

- The same Copilot in every app, with context that carries over (start in chat, finish in a spreadsheet).
- **What Copilot can see:** one screen listing each source (mail, files, chats, calendar, browser) with an on/off switch.
- **Activity log:** every action in one list, each with one-click undo.
- Sources on every answer.

**What IT gets:**

- One policy set that applies to every surface.
- Ceilings per group, for example "never send external email in Finance."
- An oversharing report that flags widely shared files before rollout.
- The same activity log, exportable for audits.

**Built on Copilot's own system:** Microsoft Design's "A simplified system" (May 12, 2026) already describes one Copilot across the Office apps, built from four parts. This brief adds a trust layer to each one ([Microsoft Design](https://microsoft.design/articles/a-simplified-system/)).

| Part | What it is today | Trust layer this brief adds |
| --- | --- | --- |
| Dynamic Action Button | Always-available entry point in every app | Shows what Copilot can see in this app, one tap away |
| Chat | The main interface and Copilot's memory across M365 | Plans show each step's tier; the activity log and undo live here |
| On-Canvas | Small UI that appears when you select content | Draft-tier only: previews the change before anything is saved |
| Suggested User Actions | Next steps that appear at the right moment | Each suggestion carries its tier, so an Act step is never one blind tap |

**Throw & Catch:** the article's pattern for handing work between the button, the canvas and Chat, so it's always clear where Copilot is focused. Microsoft says it aims "to build trust and lower cognitive friction." This brief extends it: when Copilot hands off to an Act-tier step, the hand-off pauses for the user's OK.

**Visual direction:** soft, light surfaces with diffused white and gray tones, a gradient accent reserved for the assistant itself, and calm motion that makes hand-offs felt rather than flashy.

---

## 4. Build and evaluate

**Prototype:** [`prototype.html`](../prototype.html). A clickable mock with sample data. It shows the action button, Chat, On-Canvas and suggested actions across three apps, plus the trust screens.

**What to try in it:**

1. Switch between Docs, Sheets and Mail. The same chat follows you.
2. Approve or skip the Act steps in the waiting plan.
3. Select the second paragraph and use Tighten to see an On-Canvas draft.
4. Run "Send the launch plan to the vendor" to see a High-stakes confirmation.
5. Turn off a source in What it can see, then rerun a suggestion.
6. Undo or recall anything in Activity.

### Gate G4: Prototype

| Check | Pass? |
| --- | --- |
| Core flow works end to end | Yes, with sample data |
| Works at 375px and 1440px | Yes (checked at 390px and 1300px) |
| All four tiers shown with clear differences | Yes |
| Light and dark themes | Yes |

### Gate G5: Quality

| Check | Pass? |
| --- | --- |
| 5 users can explain what the assistant can see after 2 minutes | TBD |
| 5 users can undo an action without help | TBD |
| IT admins say the policy and audit view would speed approval | TBD |
| Users don't approve High-stakes steps without reading them | TBD |

---

## Open questions

- [ ] Which IT admins can I interview to confirm what blocks rollout today?
- [ ] Should the High-stakes tier be IT-only, or can a user unlock it for themselves?
- [ ] Where does consumer Copilot fit: same trust model, or a separate product?
- [ ] How many confirmations per day before people stop reading them? Needs a test.

## Sources

- [A simplified system](https://microsoft.design/articles/a-simplified-system/), Microsoft Design, May 12, 2026
- [Announcing Copilot leadership update](https://blogs.microsoft.com/blog/2026/03/17/announcing-copilot-leadership-update), Microsoft, March 17, 2026
- [Microsoft Copilot, OpenAI, Gemini, Claude](https://fortune.com/2026/05/21/microsoft-copilot-ai-openai-satya-nadella-gemini-claude/), Fortune, May 21, 2026

## Changelog

| Date | Loop | Change |
| --- | --- | --- |
| 2026-11-28 | 1 | First draft, built on Microsoft Design's Copilot system, with a clickable prototype and case study page |
