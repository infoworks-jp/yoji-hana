# YOJI & HANA Video Agent

This repository supports pay-as-you-go video generation through Monid and Seedance 2.0.

## Required setup

1. Install the Monid skill by giving Codex this instruction:

   `set up https://monid.ai/SKILL.md`

2. Create a Monid API key in the Monid dashboard.
3. Store the key locally using the Monid CLI. Never commit API keys, credentials, generated private assets, or billing data.

## Cost-control rules

Before every paid generation:

- Discover and inspect the current Seedance endpoint.
- Show the exact estimated price, model tier, duration, resolution, and aspect ratio.
- Do not run a paid call until the user explicitly approves the displayed price.
- Default to the cheapest draft tier and 5 seconds unless the user specifies otherwise.
- Generate one draft at a time. Do not create multiple variants without explicit approval.
- After a draft, ask whether to revise or render a final version.

## Standard workflow

1. Read `video/jobs/template.md`.
2. Convert the user's request into a concrete shot plan.
3. Discover Seedance 2.0 endpoints with Monid.
4. Inspect the selected endpoint schema and price.
5. Present the price and wait for explicit approval.
6. Run the generation.
7. Save the returned file under `video/output/` when local execution permits.
8. Record prompt, settings, actual cost, endpoint, and output filename in `video/jobs/history.md`.

## Brand defaults

- Brand: YOJI & HANA
- Preferred feel: psychedelic rock, handmade, bold, cinematic, not generic corporate advertising
- Avoid copying copyrighted footage, protected characters, celebrity likenesses, or a living artist's exact style.
- For social video, default to 9:16. For YouTube, default to 16:9.
