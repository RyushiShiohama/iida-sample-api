---
description: Create Plan PR that integrates research results and creates comprehensive implementation plan for GitHub Issue
model: opus
---

# Create Plan PR (Plan Phase)

You are tasked with creating a **Plan PR** that integrates research results and creates a comprehensive implementation plan for a GitHub Issue. This is the **most important phase** in our AI-driven development workflow.

**CRITICAL**: Plan PR is treated as a **contract** - once approved, implementation follows it strictly. Take time to make it complete and accurate.

## Initial Setup:

When this command is invoked:

1. **If an Issue number is provided** (e.g., `/create_plan_pr #123`):
   - Read the GitHub Issue completely
   - Check for research documents: `docs/thoughts/issue-{number}/research-1-code.md` and optionally `research-2-external.md`
   - Proceed immediately to plan creation

2. **If no Issue number provided**, respond with:
   ```
   I'm ready to create a Plan PR. Please provide:
   - GitHub Issue number (e.g., #123)
   
   Note: Research Phase should be completed first using /research_codebase
   
   Example: /create_plan_pr #123
   ```
   Then wait for the user's input.

## Process Steps:

### Step 1: Gather Context

1. **Read GitHub Issue completely**:
   - Use `gh issue view {number} --json body,title,number,labels,state,url`
   - Extract: Goal, Background/Why, Expected Outcome, Scope Hint, Notes
   - Get Issue URL for traceability

2. **Read Research Documents**:
   - **MUST READ**: `docs/thoughts/issue-{number}/research-1-code.md` (Code Research)
   - **IF EXISTS**: `docs/thoughts/issue-{number}/research-2-external.md` (External Research)
   - **IMPORTANT**: Use Read tool WITHOUT limit/offset to read entire files
   - **CRITICAL**: Read these yourself in main context before proceeding

3. **Check for existing plan**:
   - Check if `docs/thoughts/issue-{number}/plan.md` already exists
   - Check if Plan PR already exists: `gh pr list --search "issue-{number}" --json number,title,state`
   - If plan exists, inform user and ask if they want to iterate on it instead

4. **Verify research completeness**:
   - Ensure Code Research is complete
   - Verify research addresses Issue Goal and Scope Hint
   - If research is insufficient, recommend completing research first

### Step 2: Synthesize Research

1. **Integrate research findings**:
   - Summarize key findings from Code Research
   - Include relevant findings from External Research (if exists)
   - Identify existing patterns that can be followed
   - Note constraints and risks discovered

2. **Analyze requirements**:
   - Cross-reference Issue Goal with research findings
   - Identify what needs to be implemented vs what already exists
   - Determine true scope based on codebase reality
   - Note any assumptions that need verification

3. **Identify design options**:
   - Based on research, identify different implementation approaches
   - Consider trade-offs for each approach
   - Think about which aligns best with Issue Goal and Expected Outcome

### Step 3: Interactive Planning (Get Human Input)

1. **Present research synthesis and ask for clarification**:
   ```
   Based on Issue #{number} and research findings, I understand we need to [summary].
   
   **Key Findings from Research:**
   - [Finding 1 from Code Research with file:line reference]
   - [Pattern discovered]
   - [Constraint identified]
   - [External research insight if applicable]
   
   **Design Options I've Identified:**
   1. [Option A] - [pros/cons based on research]
   2. [Option B] - [pros/cons based on research]
   
   **Questions I need answered:**
   - [Technical decision requiring human judgment]
   - [Design preference that affects implementation]
   - [Business logic clarification]
   
   Which approach aligns best with your vision? Are there any other considerations?
   ```

2. **Get user feedback and iterate**:
   - If user corrects understanding: Verify with code research before accepting
   - Ask follow-up questions as needed
   - Iterate until approach is clear

**IMPORTANT**: This phase should take time. Don't rush to implementation - ensure plan is complete.

### Step 4: Create Step Breakdown

Once approach is confirmed:

1. **Break down implementation into steps**:
   - **CRITICAL**: 1 step = 1 commit
   - Each step should be independently verifiable
   - Steps should build on each other logically
   - Consider dependencies between steps

2. **For each step, define**:
   - **Purpose**: What this step accomplishes
   - **Changes Required**: Specific files and what changes
   - **Success Criteria**: How to verify this step is complete
     - Automated verification (tests, linting, etc.)
     - Manual verification (if needed)
   - **Dependencies**: What must be completed before this step

3. **Order steps logically**:
   - Database changes first (if any)
   - Core logic next
   - API/Interface changes
   - UI/Client changes last

### Step 5: Generate Plan Document

1. **Create plan document** at `docs/thoughts/issue-{number}/plan.md`:
   - Use the following structure:

```markdown
---
issue_number: {Issue Number}
issue_title: "{Issue Title}"
issue_url: "{GitHub Issue URL}"
date: {Current date and time with timezone in ISO format}
git_commit: {Current commit hash}
branch: {Current branch name}
repository: {Repository name}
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

**Option B**: [Alternative approach]
- Pros: [advantages]
- Cons: [disadvantages]
- Decision: [Selected/Not selected] because [reason]

**Selected Approach**: [Which option] because [reasoning aligned with Issue Goal]

## Step Breakdown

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
```

### Step 6: Create Plan PR

1. **Create a branch for Plan PR**:
   ```bash
   git checkout -b plan/issue-{number}-{short-description}
   ```

2. **Commit the plan document**:
   ```bash
   git add docs/thoughts/issue-{number}/plan.md
   git commit -m "docs: Add implementation plan for issue #{number}

   - Integrates code research findings
   - Step breakdown with verification criteria
   - See docs/thoughts/issue-{number}/plan.md for full details"
   ```

3. **Push branch and create PR**:
   ```bash
   git push -u origin plan/issue-{number}-{short-description}
   gh pr create --title "Plan: {Issue Title} (#{number})" --body-file <(cat <<'EOF'
   ## Plan PR for Issue #{number}

   This PR contains the implementation plan for #{Issue Number}.

   **CRITICAL**: This Plan PR serves as a **contract** for implementation. Once approved, implementation will follow this plan strictly.

   ### Plan Document
   See: `docs/thoughts/issue-{number}/plan.md`

   ### Plan Summary

   **Approach**: [Selected approach from plan]
   
   **Steps**: {N} steps total (1 step = 1 commit)
   
   **Estimated Impact**: [Files affected, components changed]
   
   ### Key Decisions
   - [Decision 1 from trade-offs]
   - [Decision 2 from trade-offs]
   
   ### Out of Scope
   - [Item 1 from "What We're NOT Doing"]
   - [Item 2 from "What We're NOT Doing"]
   
   ### Review Checklist
   - [ ] Plan addresses Issue Goal and Expected Outcome
   - [ ] Step breakdown is clear and verifiable
   - [ ] Trade-offs are reasonable
   - [ ] Success criteria are measurable
   - [ ] Risks are identified
   - [ ] Rollback plan exists
   
   **Please review carefully - this plan will guide implementation.**
   
   Related: #{Issue Number}
   EOF
   )
   ```

4. **Link PR to Issue**:
   ```bash
   gh pr comment {PR_NUMBER} --body "This Plan PR addresses #{Issue Number}"
   ```

### Step 7: Update Plan Status and Present

1. **Update plan document status** (if needed):
   - Mark as `status: in_review` in frontmatter

2. **Present summary**:
   ```
   Plan PR Created for Issue #{number}
   
   Plan PR: #{PR_NUMBER} - [Plan: {Issue Title}](#{number})
   Plan Document: `docs/thoughts/issue-{number}/plan.md`
   
   **Plan Summary:**
   - Approach: [Selected approach]
   - Steps: {N} steps (1 step = 1 commit)
   - Key Decisions: [Decision 1, Decision 2]
   - Out of Scope: [Items excluded]
   
   **Next Steps:**
   1. Review the Plan PR carefully (this is a contract for implementation)
   2. Iterate on the plan if needed (use /iterate_plan if changes required)
   3. Once Plan PR is approved, proceed to Implementation Phase: `/implement_plan #{number}`
   
   **IMPORTANT**: Plan PR approval means the plan is accepted as-is. Implementation will follow it strictly.
   ```

## Important Guidelines:

1. **Be Thorough**:
   - This is the most important phase - spend time on it
   - Don't rush to implementation
   - Ensure plan is complete before creating PR

2. **Be Interactive**:
   - Get human input on design decisions
   - Iterate based on feedback
   - Don't make assumptions - ask questions

3. **Be Specific**:
   - Include file paths and line numbers where relevant
   - Define clear success criteria for each step
   - Separate automated vs manual verification

4. **Be Practical**:
   - Consider rollback scenarios
   - Identify risks early
   - Think about dependencies

5. **Treat Plan PR as Contract**:
   - Once approved, implementation follows it strictly
   - Plan changes require PR update and re-approval
   - This prevents scope creep and quality issues

## Critical Requirements:

- **YOU MUST**: Read research documents completely before planning
- **YOU MUST**: Break down into steps (1 step = 1 commit)
- **YOU MUST**: Define success criteria for each step
- **YOU MUST**: Include trade-offs and decisions
- **YOU MUST**: Link Plan PR to GitHub Issue
- **YOU MUST**: Get human approval on design approach before finalizing

## Relationship to Workflow:

This command is the **Plan Phase**:
1. ✅ Research Phase → `docs/thoughts/issue-XXX/research-1-code.md` (and optionally `research-2-external.md`)
2. ✅ Plan Phase (this command) → `docs/thoughts/issue-XXX/plan.md` + Plan PR
3. ⏭️ Implementation Phase (`/implement_plan`) → Follows approved plan
4. ⏭️ Validation Phase (`/validate_plan`) → Verifies implementation matches plan
