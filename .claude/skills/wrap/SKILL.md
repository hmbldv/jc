---
name: wrap
description: Close out a session so the next one can start without the old transcript. Use when the user says wrap, close, or end session, when a story or feature is finished, or when a hook reports that the wrap is stale.
---
Leave behind what the next session needs, and nothing else.

1. Read `docs/context/NOW.md` and the commits since it last changed.
2. Write `docs/context/sessions/YYYY-MM-DD-short-name.md`, 40 lines at most:

   ```
   ---
   date: YYYY-MM-DD
   tags: [two, to, five]
   ticket: ID or none
   ---
   ## Did
   ## Decided
   ## Learned
   ## Open
   ```

   "Learned" is for what cost time to find out and is not visible in the code. Write "None" where there is nothing. Do not pad.
3. Add each decision to the top of `docs/context/decisions.md` with its reason. Only record decisions the user made or accepted. Put your own suggestions under Open.
4. Rewrite `docs/context/NOW.md` so it is true today. Replace old text, do not append. 40 lines at most.
5. Never write secrets, client names or personal details. If the repo is public, write only what the user would publish.
6. Run `scripts/wrap-check`. Fix what it reports, then commit with the message `wrap: short name`.
