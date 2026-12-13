# H-1 Advisory Memo – Proposed Expansion of Credit Auto-Approval

| | |
|---|---|
| **Workpaper ref** | H-1 |
| **Engagement type** | Advisory (separate from the assurance engagement IA-2026-CC-01) |
| **Requested by** | Manager, Care Analytics |
| **Proposal** | Raise the auto-approval cap from $50 to $100 per credit in Q1 2027, keeping the 0.80 model score threshold |
| **To** | Manager, Care Analytics; Director, Customer Care Operations |
| **Copy** | Chief Audit Executive; Enterprise Risk Management; Compliance; Model Risk Management |
| **Prepared by / date** | Keerthana Veeramreddy, 2026-12-12 |
| **Reviewed by / date** | Engagement lead (simulated), 2026-12-13; review notes in A-5 |

*Fictional company and data, created for an audit training project. The proposal is simulated; all figures come from the Q3 2026 credit data.*

## 1. Purpose and scope
Care Analytics asked Internal Audit for an early view of the risks and controls to build into the proposal **while it is still in design**, so that gaps are fixed before go-live rather than found in a later audit. This memo gives advice only. It is not an audit opinion and does not rate the design.

## 2. Independence and objectivity
| Safeguard | How it is applied |
|---|---|
| Management owns the decision | Care Analytics designs, decides and implements. Internal Audit does not build, configure or approve the change |
| Disclosure | The advisory work is disclosed to the CAE and recorded separately from the assurance engagement |
| Future assurance | Any later audit of the new design will be staffed by an auditor not involved in this memo, as assigned by the CAE |
| Open issues unchanged | This memo does not change the rating or status of the open issue on the same model (ISS-01, unapproved threshold change) |

## 3. What the change would mean (Q3 2026 data)
| Measure | Q3 2026 |
|---|---|
| Credits between $50 and $100 (would become eligible for auto-approval) | **1,045 credits, $73,438.46** |
| Of these, score at or above 0.80 (would be auto-approved with no human review) | **275 credits, $19,097.40** |
| GOODWILL credits among the 275 | 67 (GOODWILL is discretionary; 116 GOODWILL credits had no ticket in Q3, F-2 Observation 3) |
| Auto-approved today, for comparison | 1,123 credits, $27,428.05 |

At Q3 volumes, the change would add about 25% more auto-approved credits and **70% more auto-approved dollars**, all with no human review.

## 4. Early risk and control view
| # | Risk in the proposed design | Control to build in before go-live |
|---|---|---|
| 1 | The model was not built or tested for credits above $50 | Model Risk validates the model on $50–$100 credits; run it in **shadow mode** (score, but still route to a rep) for one month and compare its decisions with the reps' decisions |
| 2 | Cap and threshold changes made without approval (ISS-01 is still open) | **Prerequisite:** system-enforced change control for the cap and threshold, with a named approver, live before the cap is raised |
| 3 | Discretionary GOODWILL credits approved with no ticket and no review | Exclude GOODWILL from auto-approval, or require a valid ticket ID before the model can approve it |
| 4 | Model outcomes not monitored and no named owner (A-4, R13) | Name a model owner. Monthly monitoring of approval rates, overrides and dollars by reason code and region, with thresholds that trigger review |
| 5 | Larger credits flow into the GL through an interface that cannot detect missing or duplicate batches (ISS-09) | Complete the daily subledger-to-GL reconciliation (ISS-09) before volume moves to auto-approval |
| 6 | Credits to related or own accounts approved automatically | Keep a related-party check (account contact details vs. rep details) on auto-approved credits |

## 5. Coordination with other assurance providers
| Function | Role in this change | Why it matters |
|---|---|---|
| Enterprise Risk Management | Add the model change to the risk register under model risk | Keeps the enterprise risk view current |
| Compliance | Update POL-CC-014 section 3.8 (auto-approval rules) before go-live | Policy and system must agree; the SOP was already out of date in Q3 (ISS-08) |
| Model Risk Management | Validate the model on the new range (item 1) | Internal Audit will review their validation report rather than repeat the work, to avoid duplication |
| Internal Audit | Consider the change in the 2027 audit plan | Provides independent assurance after go-live |

## 6. Conclusion
The proposal can reduce manual work, but in its current design it would move about $19K a quarter of credits to automated approval while the model's change control (ISS-01) and the GL reconciliation (ISS-09) are still open. Internal Audit suggests treating items 2 and 5 as prerequisites, and items 1, 3, 4 and 6 as design requirements. The decision rests with management.

## 7. Feedback
A short feedback request was sent to the Manager, Care Analytics, with this memo: was the advice timely, clear and useful, and what should Internal Audit do differently? Response pending.

**Preparer:** Keerthana Veeramreddy  **Reviewer:** Engagement lead (simulated), see A-5
