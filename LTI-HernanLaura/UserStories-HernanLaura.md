# LTI ATS — Product Backlog

## Prioritization

Methodology: **MoSCoW**, applied against the MVP's main value proposition (AI-native screening and job creation) and each use case's postcondition — a story is a **Must** if the use case's flow cannot reach its postcondition without it, a **Should** if it's an explicitly-named alternative flow that materially widens who can use the feature, and a **Could** if it's a refinement that improves an already-shippable flow.

| Order | ID | Title | Priority | Why |
|---|---|---|---|---|
| 1 | US-001 | Generate a job description with AI from minimal input | Must | This *is* UC1's main flow and the MVP's #1 competitive advantage (AI-native job creation). Without it there's no job posting to review, edit, or publish. |
| 2 | US-002 | Review, edit, and confirm a job posting before saving | Must | UC1's postcondition ("a complete job posting exists in draft or published state") is only reached once a draft is confirmed and persisted — this story closes the loop that US-001 opens. |
| 3 | US-003 | Write a job description manually, without AI | Should | Named alternative flow in UC1; lets recruiters who distrust or don't need AI still create postings, but the MVP's core value already ships without it. |
| 4 | US-004 | Regenerate the AI job description with adjusted parameters | Could | Named alternative flow, but it's a refinement on top of US-001 (better tone/seniority/work-mode fit) rather than a blocker to shipping a usable job posting. |

## User Stories

### US-001: Generate a job description with AI from minimal input

## User Story:
As a Recruiter,
I want to generate a complete job description by entering just the job title, department, and 3-5 key requirements,
so that I can create a high-quality job posting in minutes instead of writing one from scratch.

## Acceptance Criteria (BDD format):
Given I am logged in as a Recruiter with permission to create jobs, when I click "New Job" and submit a title, department, and between 3 and 5 key requirements, then the system generates a complete job description — role summary, responsibilities, required/preferred skills, and a suggested salary range based on market data — within 10 seconds.
Given the AI has generated a job description, when I view the result, then each section (summary, responsibilities, skills, salary range) is displayed separately and labeled.
Given I submit fewer than 3 key requirements, when I click "New Job", then the system shows a validation error naming the missing requirements and does not call the AI generation step.
Given the AI generation service is unavailable or times out, when I submit my input, then the system shows an error message and offers to retry or switch to writing the description manually (US-003).

## Additional Notes:
Generation runs through the dedicated AI Module described in the architecture, which abstracts the LLM provider so it stays swappable. The source of "market data" for the suggested salary range is not specified in the design doc — needs a product decision (e.g., a licensed compensation data API) before build. Because the recruiter is actively waiting on this result in the main flow, treat it as a synchronous request/response rather than the async Bull-queue pattern used for resume parsing/scoring — confirm with engineering during refinement.

## Related User Stories:
US-002: Review, edit, and confirm a job posting before saving
US-003: Write a job description manually, without AI
US-004: Regenerate the AI job description with adjusted parameters

## INVEST Evaluation:
✅ Independent: Can be built and demoed on its own (generation → display), though it only becomes shippable end-to-end once US-002 lets the recruiter save the result.
✅ Negotiable: The LLM provider, prompt design, and salary-data source are all open implementation choices.
✅ Valuable: Directly delivers the MVP's headline value proposition — a complete job posting from minimal input.
✅ Estimable: Scope is concrete (3 inputs in, 4 sections out); the only open unknown is the salary-data source, which is called out above.
✅ Small: A single generation call and result view — fits comfortably in a sprint.
✅ Testable: Every criterion has a measurable outcome (field count, time bound, validation message, fallback path).

### US-002: Review, edit, and confirm a job posting before saving

## User Story:
As a Recruiter,
I want to review and edit a generated or manually-written job description before confirming it,
so that I can make sure the posting matches my company's voice and requirements before it goes live.

## Acceptance Criteria (BDD format):
Given a draft job description is displayed (AI-generated or manual), when I edit any field — summary, responsibilities, skills, or salary range — then the change is reflected immediately in the preview.
Given I have finished reviewing and editing, when I click "Confirm", then the system saves the job posting with status "draft", linked to my recruiter account and company, ready for publishing.
Given I leave a required field (title, department, or role summary) empty, when I click "Confirm", then the system shows a validation error listing the missing fields and does not save the posting.
Given I close or navigate away from the job form without clicking "Confirm", when I return to the job list, then no job posting was created for that attempt.

## Additional Notes:
Maps to the JOB_POSTING entity's `status: draft/published/closed` field; `company_id` and `recruiter_id` must be set from the authenticated session per the multi-tenant design (isolation by `company_id` on every table). Publishing itself (moving draft → published, distributing to job boards) is out of scope for this story — it's use case 2 in the design doc's main use case list, not part of UC1.

## Related User Stories:
US-001: Generate a job description with AI from minimal input
US-003: Write a job description manually, without AI
US-004: Regenerate the AI job description with adjusted parameters

## INVEST Evaluation:
✅ Independent: The edit/save mechanics don't care whether content came from AI or manual entry, so it can be built in parallel with US-001/US-003 against placeholder draft content — but it needs one of them to have real content to review in an end-to-end demo.
✅ Negotiable: Whether edits autosave versus require an explicit "Confirm" click, and whether a preview pane is shown, are open UI decisions.
✅ Valuable: This is the step that actually produces a persisted job posting — without it, UC1 never reaches its postcondition.
✅ Estimable: Well-bounded CRUD-style work against a known entity (JOB_POSTING).
✅ Small: Standard form-edit-and-save flow, completable within a sprint.
✅ Testable: Each criterion names a concrete, checkable outcome (field sync, saved status, validation message, no orphan record).

### US-003: Write a job description manually, without AI

## User Story:
As a Recruiter,
I want the option to skip AI generation and write the job description myself,
so that I keep full control when I already know what I want to publish or the AI output doesn't fit the role.

## Acceptance Criteria (BDD format):
Given I click "New Job", when I choose "Write manually" instead of using AI, then I see empty, directly editable fields for role summary, responsibilities, required/preferred skills, and salary range.
Given I fill in all required fields by hand, when I click "Confirm", then the system saves the job posting with status "draft", the same as an AI-generated one (US-002).
Given I leave a required field empty, when I click "Confirm", then the system shows a validation error listing the missing fields, consistent with US-002's validation behavior.
Given I started writing manually, when I decide I want AI help after all, then I can switch to AI generation and have the title, department, and any requirements already entered carried over as the AI's input.

## Additional Notes:
Reuses the same save/validation logic as US-002 — the only difference is the initial state of the fields (empty vs. AI-populated). The "switch to AI mid-flow" criterion is an inferred edge case (not explicit in the design doc's alternative flows) and should be validated with the team; if it adds meaningful complexity, it can be descoped to a separate, lower-priority story.

## Related User Stories:
US-001: Generate a job description with AI from minimal input
US-002: Review, edit, and confirm a job posting before saving

## INVEST Evaluation:
✅ Independent: Reuses US-002's save path but is technically shippable on its own — a recruiter could create postings with only this flow.
✅ Negotiable: The exact entry point (a toggle vs. two separate buttons) is a UI detail left open.
⚠️ Valuable: Valuable as an escape hatch for recruiters who distrust AI output, but it's the design doc's explicit fallback rather than a differentiator — flagged here rather than checked outright so the team weighs its priority honestly against Must-have work.
✅ Estimable: Small, well-understood scope building on US-002.
✅ Small: Fits well within a sprint, especially once US-002 exists.
✅ Testable: Validation and save criteria are concrete and reuse US-002's already-testable behavior.

### US-004: Regenerate the AI job description with adjusted parameters

## User Story:
As a Recruiter,
I want to regenerate the AI job description after adjusting parameters like tone, seniority level, and work mode,
so that I can quickly get a better-fitting variant without re-entering my original input from scratch.

## Acceptance Criteria (BDD format):
Given an AI-generated draft exists, when I set tone (e.g., formal/casual), seniority level, and work mode (remote/hybrid/onsite) and click "Regenerate", then the system produces a new description reflecting those parameters within 10 seconds, reusing the original title, department, and requirements.
Given I click "Regenerate", when the new version is ready, then the system asks me to confirm before replacing the currently displayed draft, so I don't lose edits by accident.
Given the regeneration request fails (AI service error or timeout), when I click "Regenerate", then the previously displayed draft remains unchanged and the system shows an error message with a retry option.
Given I regenerate a draft multiple times, when I view the job posting, then only the most recently generated version is shown — the MVP does not need to keep a version history of prior regenerations.

## Additional Notes:
Depends on US-001's generation call, parameterized with `seniority_level` and `work_mode` (both already present as JOB_POSTING fields in the data model) plus a tone parameter not currently in the data model — needs a schema addition or can be treated as a prompt-only parameter not persisted separately. "No version history for MVP" is an assumption flagged for product sign-off; if recruiters want to compare variants, this story would need to grow or a follow-up story would need to be added.

## Related User Stories:
US-001: Generate a job description with AI from minimal input
US-002: Review, edit, and confirm a job posting before saving

## INVEST Evaluation:
✅ Independent: Builds on US-001's generation mechanism but is a separable, addable capability — US-001 ships and delivers value without it.
✅ Negotiable: Which parameters are exposed (tone, seniority, work mode) and whether tone is persisted are open for discussion.
✅ Valuable: Saves recruiters from re-entering input and manually rewriting sections when the first AI draft isn't quite right.
✅ Estimable: Bounded scope — a parameterized variant of an already-estimated generation call.
✅ Small: Fits in a sprint, especially once US-001 exists.
✅ Testable: Time bound, confirm-before-overwrite behavior, and failure handling are all concretely checkable.
