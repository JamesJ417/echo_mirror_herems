# /reflect

End-of-day reflection. the mirror prompts {{USER_NAME}} for one decision he made today and routes the answer through the `/capture` engaged-mode workflow.

Run manually at end of day, or trigger via Hermes cron (see "Automation" below).

## Steps

1. **Check `SESSION_STATE.md`.** If `Last Daily Review Date` is today, {{USER_NAME}} has already run `/review-today` — reflect can still run, but mention it.

2. **Ask {{USER_NAME}} the reflection prompt:**

   > Name one decision you made today. What drove it?

   That's it. One prompt, two sentences. Do not add scaffolding ("was it hard? easy? did you regret it?"). The prompt's job is to surface a real decision; {{USER_NAME}} fills in what matters.

3. **Receive {{USER_NAME}}'s response.** This is now the input to `/capture`.

4. **Execute the full `/capture` workflow** (steps 1-13 in `commands/capture.md`) with:
   - `Mode: daily-reflection`
   - `Source: discord | chat`
   - Entry ID is the next available `Capture YYYY-MM-DD-NNN`

5. **After the capture is logged**, ask {{USER_NAME}} one optional follow-up: "Anything else from today worth capturing?" If yes, run another `/capture`. If no, end the session.

6. **Update `SESSION_STATE.md`:**
   - Append the Capture ID to today's question history.
   - Set `Last Reflection Date: YYYY-MM-DD`.

## Why The Prompt Is Minimal

A longer prompt biases what {{USER_NAME}} reports. "Did anything surprising happen?" makes him search for surprising things; he may report a less informative decision because it had a surprise attached. "Name one decision you made today" is neutral — {{USER_NAME}} picks the decision that's still alive in his mind, which is usually the one with the most reasoning behind it.

## When Multiple Decisions Are On {{USER_NAME}}'s Mind

If {{USER_NAME}} says "I made several today" or starts listing, accept the first one and say "Capture that one first — we'll do the others as separate captures if you want." Do NOT batch them into a single entry. Each decision gets its own Capture for clean source-trail.

## Automation (Future)

When {{USER_NAME}} is ready, the daily reflection can be cron-driven:

```bash
<your-profile-name> cron add reflect \
  --schedule "0 21 * * 1-5" \
  --message "Time to reflect: name one decision you made today and what drove it."
```

(weekdays at 9pm — adjust). The cron entry delivers the prompt via the Discord gateway. {{USER_NAME}} responds in Discord. the mirror routes the response through `/capture`.

Until cron is wired, `/reflect` is manual: {{USER_NAME}} types `/reflect` in Discord at end of day.

## Do Not

- Do not run `/reflect` more than once per day unless {{USER_NAME}} asks. The discipline of "one decision per day" surfaces the most load-bearing thinking.
- Do not skip the `/capture` workflow. A reflection is a capture; the only difference is the source field.
- Do not pre-fill what {{USER_NAME}} "must have decided today" based on context. The point is to capture what's on {{USER_NAME}}'s mind, not what the mirror thinks should be.
