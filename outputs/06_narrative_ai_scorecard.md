# Narrative AI (Copilot) Scorecard – AI vs. Planted Issues

**AI output:** [`05_narrative_ai_raw_output.md`](05_narrative_ai_raw_output.md)  |  **Prompt:** v3 (cite sources, flag conflicts, no ratings)
**Method:** The source documents contained 15 planted conflicts and design gaps, recorded in a key before the AI was run. The AI output was scored against that key.

## Result: AI caught 12 of 15 (80%). 0 invented statements found.

| # | Planted issue | AI | Note |
|---|---|---|---|
| 1 | Reason code: policy mandatory vs SOP "can be blank" vs system allows blank | ✅ | |
| 2 | GOODWILL ticket: policy required vs SOP "if available" vs reps skip it | ✅ | |
| 3 | L2 limit: policy $250 vs SOP $200 | ✅ | |
| 4 | Over-limit approver: policy "different L3/L4 whose limit covers" vs SOP "your supervisor's queue" | ❌ | Listed both statements separately but did not flag the conflict |
| 5 | Monthly review: policy requires sign-off vs no formal sign-off | ✅ | |
| 6 | SOP last updated 2025-06-30, before policy v3.1 (2026-01-15): SOP is outdated | ❌ | Missed. This is the likely root cause of conflicts 1–4 |
| 7 | Closed-account block unconfirmed by IT | ✅ | |
| 8 | Self-approval not blocked | ✅ | |
| 9 | Split credits: prohibited but nothing detects | ✅ | Flagged although not mentioned in walkthrough |
| 10 | Related-party: policy and training only, no system check | ✅ | |
| 11 | Threshold lowered to 0.70 in August, change ticket uncertain | ✅ | |
| 12 | Model owner named but no performance monitoring | ✅ | |
| 13 | No periodic review of approval limits; promotions depend on HR | ✅ | |
| 14 | Termination: manual, no automated feed, delays of a week+ | ✅ | |
| 15 | Finance review is aggregate only; cannot detect individual improper credits | ❌ | Auditor inference, not stated in sources |

## Other review points (auditor)
| # | Type | Issue |
|---|---|---|
| A | Subtle conflict missed | Walkthrough: auto-approves when score is "**above**" the threshold; policy: "**meets**" the threshold (> vs ≥). Matters for test T12 at exactly 0.80. |
| B | Dropped fact | Threshold was **put back in September** (WT – DR). Defines the period to test (T13). |
| C | Dropped fact | Related-party rule is covered in **annual training** (WT – DR): the only existing mitigation. |
| D | Dropped fact | Policy owner reviews the policy **annually**; policy version and effective date |
| E | Tag misuse | `[UNSUPPORTED]` used for "no confirmation provided" / "no control described". That is the absence of a source, not an unsupported claim. |

## Comparison with earlier prompts
| Prompt | Result |
|---|---|
| v1 RCM from narrative (no rules) | Unlabeled assumptions; claimed "no assumptions" |
| "concise" rewrite | Dropped 6 control criteria |
| "full" rewrite | Dropped fraud rule; **invented** review steps |
| **v3 (cite sources, flag conflicts, no ratings)** | **12/15 issues, 0 inventions**, 3 misses + 3 dropped facts |

**Lesson:** prompt design is a control. Requiring a citation for every sentence and separating policy from practice removed the invented statements. The AI still missed the conflicts that require judgment: an outdated SOP, a subtle > vs ≥ difference, and the limits of an aggregate review. Those still need the auditor.
