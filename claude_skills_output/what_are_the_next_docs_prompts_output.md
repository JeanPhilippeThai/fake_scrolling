# Next docs prompts

2026-12-07 · commit a0670ac · fingerprint 46333ffb3c92

The docs are not clean: fix them before running the next prompts.

## Doc tests
| Doc test | Output | Result |
| --- | --- | --- |
| test-design-and-docs-conformity | `claude_skills_output/design_and_docs_check_output.md` | Failed: 3 Blocking (#46, #47, #48), 5 Major, 13 Minor |

## Fix first
1. **#47 L3-11** (D-230, E-14, F-060): E-14 still counts two phones once (D-105, D-147) and F-060 keeps D-111's server rule, against D-230. Class A: E-14's first field « téléphone, pas le compte (D-230) »; remove F-060's state of D-111.
2. **#48 L3-11** (D-220, D-223, F-036): F-036 still sends « vue » to the server, has the server erase a finished story, and cites FL-13 (retired). Class A: « « vue » enregistrée à la fermeture (D-078) », « fin : 24 h après la publication, la story disparaît du téléphone (D-079) », and the question « Une story en cours de lecture sur P-10 quand sa fin arrive : la lecture va-t-elle jusqu'au bout ? ».
