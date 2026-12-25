# Judge panel (n8n)

A self-training agent writes 1,000 answers in every round. Seven AI judges vote on each answer, and the agent trains on the answers that at least 4 of them approve. `Judge panel.json` is the n8n workflow the team uses for that decision.

## Files

| File | What it holds |
|---|---|
| `Judge panel.json` | The team's workflow. The block `Accept or reject` adds up the votes of an answer. |
| `data/votes.csv` | 42,000 votes: 7 judges on 6,000 answers from 6 rounds. `answer_id, round, judge, base_model` (the model the judge is built on), `vote` (1 = approve), `correct` (later check against the answer key), `vote_right` (1 = the vote matched that check). |
| `data/judges.csv` | The seven judges with their base model and the round they were added. |

The votes are synthetic, made with a seeded random generator.

## Workflow

- Left: read the votes and turn the number columns into numbers.
- `Accept or reject`: the decision script. Its first lines hold the settings.
- Top right: save every answer with its decision as `final output 2.csv`.
- Bottom right: keep the accepted answers and show, for each round, the share that is correct (`average_correct`) and how many were accepted (`count_answer_id`).

The check against the answer key comes weeks later, so it can't be used to accept answers.

## Running it

n8n 2.49.9, local. File paths in the workflow expect this folder at `/Users/Shared/recorder/judge-panel-starter`. Start n8n with `N8N_PAYLOAD_SIZE_MAX=256`, because the vote log is large.

1. Start n8n and open http://localhost:5678.
2. Import `Judge panel.json` and press Execute. It takes about 10 seconds.

`scripts/make_deliverables.sh` packs the results.

License: CC0 1.0.
