---
description: Handle plan deviation by documenting change request and updating Plan PR
model: opus
---

# Plan Change Request (Plan Deviation Handler)

**CRITICAL**: This command is invoked when a plan deviation is required during implementation. It ensures proper governance by requiring Plan PR update and re-approval.

## When to Use

This command should be invoked when:
- ✅ Major plan deviation is discovered during implementation
- ✅ Plan step cannot be followed exactly as specified
- ✅ Scope change is needed
- ✅ Different approach is required due to discovered constraints

**DO NOT** use this for:
- ❌ Minor adaptations (variable name changes, code style)
- ❌ Code style variations that don't change behavior
- ❌ Simple refactoring that maintains behavior

## Getting Started

When invoked:

1. **If Issue number and deviation details are provided**:
   - Read the plan from `docs/thoughts/issue-{number}/plan.md`
   - Understand the deviation needed
   - Document the change request
   - Update Plan PR with proposed changes

2. **If only Issue number provided**, respond with:
   ```
   I've detected a plan deviation. Please describe:
   - What step or part of the plan cannot be followed
   - Why the deviation is needed
   - What changes are proposed
   
   Example: Step 3 requires different approach because [reason]
   ```
   Then wait for the user's input.

## Process

### Step 1: Understand Deviation

1. **Read Plan**:
   - Read `docs/thoughts/issue-{number}/plan.md`
   - Identify the step or section that needs deviation
   - Understand original intent

2. **Analyze Deviation**:
   - What cannot be followed exactly?
   - Why is deviation needed?
   - What constraints were discovered?
   - What impact does this have?

3. **Categorize Deviation**:
   - **Minor**: Code style, naming, minor refactoring (document in commit, proceed)
   - **Major**: Different approach, scope change, significant modification (STOP, update plan)

### Step 2: Document Deviation

**CRITICAL**: For major deviations, document in `docs/thoughts/issue-{number}/decisions.md`:

```markdown
### Decision: Plan Deviation for Step N

**Date**: {Current date}
**Made By**: AI / {Username}
**Context**: {Why deviation is needed}

**Original Plan**:
[What the plan specified]

**Discovered Constraint**:
[What was discovered that prevents following plan]

**Proposed Change**:
[What change is proposed]

**Impact**:
- [Impact 1]
- [Impact 2]

**Options Considered**:
1. [Option A] - [Pros/Cons]
2. [Option B] - [Pros/Cons]

**Recommendation**: [Which option]
**Rationale**: [Why this option]
```

### Step 3: Present Change Request

```
Plan Deviation Detected in Issue #{number}

**Step/Section**: Step N - [Step name]

**Original Plan**:
[What plan specified]

**Discovered Issue**:
[What prevents following plan]

**Proposed Change**:
[What change is needed]

**Impact**:
- [Impact on implementation]
- [Impact on other steps]
- [Impact on Issue Goal]

**Options**:
1. [Proceed with deviation] - [Pros/Cons]
2. [Update Plan PR first] - [Pros/Cons] (RECOMMENDED for major changes)

**Recommendation**: Update Plan PR first

How should I proceed?
```

### Step 4: Get Human Approval

**CRITICAL**: For major deviations, get human approval before proceeding.

1. **Present Options**:
   - Option A: Proceed with deviation (minor changes only)
   - Option B: Update Plan PR first, get re-approval (major changes)

2. **Wait for Decision**:
   - Human chooses option
   - Document decision in `decisions.md`

### Step 5: Update Plan PR (if approved)

**If human approves Plan PR update**:

1. **Update Plan Document**:
   - Modify `docs/thoughts/issue-{number}/plan.md`
   - Update relevant step(s) with new approach
   - Update success criteria if needed
   - Document deviation in "Risk & Unverified Items" section

2. **Commit Plan Changes**:
   ```bash
   git add docs/thoughts/issue-{number}/plan.md
   git add docs/thoughts/issue-{number}/decisions.md
   git commit -m "docs(issue-{number}): Update plan for Step N deviation

   Deviation: [Brief description]
   Reason: [Why deviation needed]
   Impact: [Impact on implementation]
   
   See decisions.md for details.
   "
   ```

3. **Push to Plan PR Branch**:
   ```bash
   git push
   ```

4. **Update Plan PR Description**:
   - Add section explaining deviation
   - Request re-review
   - Link to decision document

5. **Wait for Re-approval**:
   - Inform user that Plan PR needs re-approval
   - Do not proceed with implementation until Plan PR is re-approved

### Step 6: Continue Implementation (after re-approval)

**Once Plan PR is re-approved**:

1. **Resume Implementation**:
   - Continue with updated plan
   - Follow new approach from updated plan
   - Document in commit message that plan was updated

2. **Update Validation**:
   - Update validation.md to note plan deviation and approval
   - Document that implementation follows updated plan

## Exception: Minor Deviations

**For minor deviations only** (not requiring Plan PR update):

1. **Document in Commit Message**:
   ```bash
   git commit -m "feat(issue-{number}): Implement Step N with minor adaptation

   Adaptation: [Brief description]
   Reason: [Why adaptation needed]
   
   Plan deviation: Minor (documented in commit message only)
   ```

2. **Proceed with Implementation**:
   - Continue with adaptation
   - No need to update Plan PR
   - Document in decisions.md for record

## Important Guidelines:

1. **Be Conservative**:
   - When in doubt, treat as major deviation
   - Better to update plan than proceed without approval
   - Maintain plan as contract

2. **Be Transparent**:
   - Document all deviations clearly
   - Explain why deviation is needed
   - Show impact assessment

3. **Be Respectful**:
   - Plan PR approval represents human judgment
   - Major changes need human re-review
   - Don't bypass approval process

## Critical Requirements:

- **YOU MUST**: STOP implementation for major deviations
- **YOU MUST**: Document deviation in decisions.md
- **YOU MUST**: Update Plan PR and get re-approval for major deviations
- **YOU MUST**: Not proceed without approval for major changes
- **YOU MUST**: Document minor deviations in commit messages

## Relationship to Workflow:

This command is used during **Implementation Phase** when:
- Plan deviation is discovered
- Implementation cannot follow plan exactly
- Scope change is needed

**Process Flow**:
1. Deviation discovered → `/plan_change_request #123`
2. Document deviation → Update decisions.md
3. Get approval → Update Plan PR (if major)
4. Wait for re-approval → Resume implementation
5. Continue with updated plan
