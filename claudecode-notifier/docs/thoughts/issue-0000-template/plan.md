---
issue_number: 0000
issue_title: "TEMPLATE - Implementation Plan"
issue_url: "https://github.com/OWNER/REPO/issues/0000"
date: YYYY-MM-DDTHH:MM:SS+09:00
git_commit: TEMPLATE_COMMIT_HASH
branch: TEMPLATE_BRANCH
repository: {REPOSITORY_NAME}
status: draft
---

# Implementation Plan: {Issue Title}

**Issue**: #{Issue Number} - [{Issue Title}]({Issue URL})
**Date**: {Current date and time}
**Git Commit**: {Current commit hash}

## Issue Traceability

### Goal
{Goal from Issue}

### Expected Outcome
{Expected Outcome from Issue}

### Background / Why
{Background from Issue}

### Scope Hint
{Scope Hint from Issue}

## Research Summary

### Code Research Findings
[Key findings from `research-1-code.md`]
- [Finding 1 with file:line reference]
- [Pattern identified]
- [Constraint discovered]

### External Research Findings (if applicable)
[Key findings from `research-2-external.md`]
- [External option/approach]
- [Source URL]
- [Trade-off considered]

## Current State Analysis

[What exists now, what's missing, key constraints discovered from research]

## Desired End State

[Specification of desired end state after plan is complete, and how to verify it matches Expected Outcome]

## What We're NOT Doing

[Explicitly list out-of-scope items to prevent scope creep]

## Implementation Approach

[High-level strategy and reasoning for selected approach]

### Trade-offs Considered

**Option A**: [Approach]
- Pros: [advantages]
- Cons: [disadvantages]
- Decision: [Selected/Not selected] because [reason]

**Selected Approach**: [Which option] because [reasoning aligned with Issue Goal]

## Step Breakdown

**CRITICAL**: 1 step = 1 commit. Each step must pass automated verification before proceeding.

### Step 1: [Descriptive Name]

**Purpose**: [What this step accomplishes]

**Changes Required**:

#### File: `path/to/file.ext`
**Changes**: [Summary of changes]
```[language]
// Specific code to add/modify (if relevant)
```

**Dependencies**: [What must be completed first]

**Success Criteria**:

#### Automated Verification:
- [ ] [Test/command to run] passes: `make test-component`
- [ ] [Linting/type checking]: `npm run lint`
- [ ] [Build/compilation]: `make build`

#### Manual Verification (if needed):
- [ ] [Manual test step]
- [ ] [Visual/UI verification]

**Implementation Note**: After completing this step and all automated verification passes, pause for manual confirmation before proceeding to the next step (unless executing multiple steps consecutively).

---

### Step 2: [Descriptive Name]

[Similar structure...]

---

[Continue for all steps...]

## Risk & Unverified Items

[Known risks or items that need verification during implementation]

## Validation Strategy

### Step Validation
[How each step is validated as it's implemented]

### Global Validation (After All Steps)
- [ ] Requirements met: Verify Goal and Expected Outcome achieved
- [ ] Design validation: Architecture decisions still valid
- [ ] Performance impact: No performance regression
- [ ] Security impact: Security considerations addressed
- [ ] Future risk assessment: Any new risks introduced?

## Testing Strategy

### Unit Tests:
- [What to test]

### Integration Tests:
- [End-to-end scenarios]

### Manual Testing Steps:
1. [Specific step to verify feature]
2. [Another verification step]
3. [Edge case to test manually]

## Rollback Plan

[How to rollback if implementation fails or needs to be reverted]

## References

- Issue: #{Issue Number} - [{Issue Title}]({Issue URL})
- Code Research: `docs/thoughts/issue-{number}/research-1-code.md`
- External Research: `docs/thoughts/issue-{number}/research-2-external.md` (if applicable)
- Related implementations: [file:line references]
