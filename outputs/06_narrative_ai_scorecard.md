# B-7 AI Narrative Accuracy Review – Results Against 15 Known Issues

| | |
|---|---|
| **Workpaper ref** | B-7 |
| **Engagement** | TelcoCo Billing Credits & Adjustments Audit, Q3 2026 (IA-2026-CC-01) |
| **Objective** | Determine whether the AI-drafted narrative (B-6) is complete and accurate before any reliance |
| **Item reviewed** | B-6 ([05_narrative_ai_raw_output.md](05_narrative_ai_raw_output.md)), produced with prompt v3 (B-5) |
| **Method** | The source documents contain 15 conflicts and design gaps, recorded in a key before the AI was run. The AI output was compared with the key item by item, then reviewed for dropped facts and invented statements. |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-06 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

## 1. Result
**AI identified 12 of 15 issues (80%). No invented statements were found.**

## 2. Comparison with the key

| # | Known issue | Identified by AI | Auditor note |
|---|---|---|---|
| 1 | Reason code: policy mandatory vs SOP "can be blank" vs system allows blank | Yes | |
| 2 | GOODWILL ticket: policy required vs SOP "if available" vs reps skip it | Yes | |
| 3 | L2 limit: policy $250 vs SOP $200 | Yes | |
| 4 | Over-limit approver: policy "different L3/L4 whose limit covers" vs SOP "your supervisor's queue" | **No** | Listed both statements separately but did not flag the conflict |
| 5 | Monthly review: policy requires sign-off vs no formal sign-off | Yes | |
| 6 | SOP last updated 2025-06-30, before policy v3.1 (2026-01-15): SOP is outdated | **No** | Missed. This is the likely root cause of conflicts 1–4 |
| 7 | Closed-account block unconfirmed by IT | Yes | |
| 8 | Self-approval not blocked | Yes | |
| 9 | Split credits: prohibited but nothing detects | Yes | Flagged although not mentioned in walkthrough |
| 10 | Related-party: policy and training only, no system check | Yes | |
| 11 | Threshold lowered to 0.70 in August, change ticket uncertain | Yes | |
| 12 | Model owner named but no performance monitoring | Yes | |
| 13 | No periodic review of approval limits; promotions depend on HR | Yes | |
| 14 | Termination: manual, no automated feed, delays of a week+ | Yes | |
| 15 | Finance review is aggregate only; cannot detect individual improper credits | **No** | Auditor inference, not stated in sources |

## 3. Other review points (auditor)
| # | Type | Issue |
|---|---|---|
| A | Subtle conflict missed | Walkthrough: auto-approves when score is "**above**" the threshold; policy: "**meets**" the threshold (> vs ≥). Matters for test T12 at exactly 0.80. |
| B | Dropped fact | Threshold was **put back in September** (WT – DR). Defines the period to test (T13). |
| C | Dropped fact | Related-party rule is covered in **annual training** (WT – DR): the only existing mitigation. |
| D | Dropped fact | Policy owner reviews the policy **annually**; policy version and effective date |
| E | Tag misuse | `[UNSUPPORTED]` used for "no confirmation provided" / "no control described". That is the absence of a source, not an unsupported claim. |

## 4. Comparison with earlier prompts
| Prompt | Result |
|---|---|
| v1 RCM from narrative (no rules) | Unlabeled assumptions; claimed "no assumptions" |
| "concise" rewrite | Dropped 6 control criteria |
| "full" rewrite | Dropped fraud rule; **invented** review steps |
| **v3 (cite sources, flag conflicts, no ratings)** | **12/15 issues, 0 inventions**, 3 misses + 3 dropped facts |

## 5. Conclusion
Prompt design operates as a control. Requiring a citation for every sentence and separating policy from practice removed the invented statements. The AI still missed the conflicts that require judgment: an outdated SOP, a subtle > vs ≥ difference, and the limits of an aggregate review. Those still need the auditor.

The AI narrative is not relied upon on its own; the missed and dropped items above were added by the auditor in B-4.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
