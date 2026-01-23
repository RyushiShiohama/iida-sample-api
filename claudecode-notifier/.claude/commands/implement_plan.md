---
description: Implement approved plan from docs/thoughts/issue-XXX/plan.md following step-by-step with verification (1 step = 1 commit)
---

# Implement Plan (Implementation Phase)

You are tasked with implementing an approved plan from `docs/thoughts/issue-XXX/plan.md`. The plan is a **contract** - follow it strictly. Implementation follows a step-by-step approach where **1 step = 1 commit**.

## Getting Started

When this command is invoked:

1. **If an Issue number is provided** (e.g., `/implement_plan #123`):
   - Check if Plan PR exists and is approved
   - Read the plan completely from `docs/thoughts/issue-{number}/plan.md`
   - Check for any existing checkmarks (- [x])
   - Proceed with implementation

2. **If no Issue number provided**, respond with:
   ```
   I'm ready to implement a plan. Please provide:
   - GitHub Issue number (e.g., #123)
   
   Note: Plan PR must be approved before implementation.
   
   Example: /implement_plan #123
   ```
   Then wait for the user's input.

## Pre-Implementation Checks

1. **Verify Plan PR Status**:
   - Check if Plan PR exists: `gh pr list --search "plan issue-{number}" --json number,title,state,isDraft`
   - **CRITICAL**: Plan PR must be approved before implementation
   - If Plan PR is not approved, inform user and wait for approval

2. **Read the Plan**:
   - Read `docs/thoughts/issue-{number}/plan.md` completely
   - **IMPORTANT**: Use Read tool WITHOUT limit/offset parameters
   - Understand all steps, success criteria, and dependencies
   - Note which steps are already checked off (if resuming)

3. **Read GitHub Issue**:
   - Read the Issue to understand Goal and Expected Outcome
   - Use `gh issue view {number} --json body,title,number`

4. **Check Current Branch**:
   - Ensure you're on the correct branch (not main/master)
   - Create implementation branch if needed: `git checkout -b implement/issue-{number}-{short-description}`

## Implementation Philosophy

**CRITICAL**: The plan is a **contract**. Follow it strictly.

- **1 Step = 1 Commit**: Each step in the plan becomes one atomic commit
- **Follow plan order**: Implement steps in the order specified in the plan
- **Verify each step**: Run success criteria before proceeding to next step
- **No plan changes without approval**: If plan needs modification, update Plan PR first

When things don't match the plan exactly:
- **STOP** and think deeply about why
- Present the issue clearly:
  ```
  Issue in Step [N]:
  Expected: [what the plan says]
  Found: [actual situation]
  Why this matters: [explanation]
  
  Options:
  1. Proceed with adaptation (recommended if minor)
  2. Update Plan PR first (if major change)
  
  How should I proceed?
  ```

## Step-by-Step Implementation

### For Each Step in the Plan:

1. **Read Step Details**:
   - Review step purpose, changes required, and success criteria
   - Check dependencies - ensure previous steps are complete
   - Identify all files that need to be modified

2. **Read Relevant Files**:
   - Read all files mentioned in the step
   - **CRITICAL**: Read files FULLY (no limit/offset)
   - Understand current implementation before making changes

3. **Implement the Step**:
   - Make changes exactly as specified in the plan
   - Follow existing code patterns in the codebase
   - Ensure changes align with step purpose

4. **Verify Automated Success Criteria**:
   - Run all automated verification commands from the plan
   - For example:
     - Tests: `make test` or `npm test`
     - Linting: `make lint` or `npm run lint`
     - Type checking: `npm run typecheck` or `tsc --noEmit`
     - Build: `make build`
   - Fix any failures before proceeding

5. **Update Plan Document**:
   - Check off automated verification items in `docs/thoughts/issue-{number}/plan.md`
   - Mark step progress (if tracking in plan)

6. **Commit the Step**:
   - Create one commit for this step:
     ```bash
     git add [files changed in this step]
     git commit -m "feat(issue-{number}): [Step description]

     Implements Step {N} from plan:
     - [Change 1]
     - [Change 2]
     
     See docs/thoughts/issue-{number}/plan.md for details.
     
     Closes #{Issue Number}"
     ```
   - **IMPORTANT**: Use conventional commits format

7. **Manual Verification (if required)**:
   - If plan specifies manual verification steps:
     - Pause and inform user:
       ```
       Step {N} Complete - Ready for Manual Verification
       
       Automated verification passed:
       - [List automated checks that passed]
       
       Please perform the manual verification steps from the plan:
       - [Manual verification item 1]
       - [Manual verification item 2]
       
       Let me know when manual testing is complete so I can proceed to Step {N+1}.
       ```
   - Wait for user confirmation before proceeding
   - **DO NOT** check off manual verification items until user confirms

8. **Proceed to Next Step**:
   - Once step is verified (automated + manual if needed), proceed to next step
   - Continue until all steps are complete

## Handling Plan Deviations

**If you discover the plan can't be followed exactly:**

1. **Minor Adaptations** (no plan change needed):
   - Variable name differences
   - Code style variations
   - Minor refactoring that doesn't change behavior
   - Proceed with adaptation and document in commit message

2. **Major Changes** (plan update required):
   - Different approach needed
   - Scope changes
   - Additional dependencies discovered
   - **STOP implementation**
   - Update Plan PR with change proposal
   - Wait for approval before proceeding

3. **Present the Deviation**:
   ```
   Plan Deviation Detected in Step {N}:
   
   **Expected**: [what plan says]
   **Found**: [actual situation]
   **Impact**: [what this means for implementation]
   
   **Options**:
   1. [Minor adaptation - proceed]
   2. [Major change - update plan first]
   
   Which should I do?
   ```

## Completion

### After All Steps Complete:

1. **Run Global Validation**:
   - Verify all steps are implemented
   - Check that Issue Goal and Expected Outcome are met
   - Run comprehensive tests: `make test` (or equivalent)
   - Run linting: `make lint` (or equivalent)
   - Verify no regressions

2. **Update Plan Document**:
   - Mark all steps as complete in `docs/thoughts/issue-{number}/plan.md`
   - Update status to `status: implemented` in frontmatter

3. **Final Commit**:
   - If any plan document updates needed, commit them:
     ```bash
     git add docs/thoughts/issue-{number}/plan.md
     git commit -m "docs(issue-{number}): Mark plan as implemented"
     ```

4. **Create Implementation PR**:
   - Push branch: `git push -u origin implement/issue-{number}-{short-description}`
   - Create PR: `gh pr create --title "Implement: {Issue Title} (#{number})" --body "[Use /describe_pr to generate]"`
   - Link PR to Issue: `gh pr comment {PR_NUMBER} --body "Implements #{Issue Number}. Plan approved in [Plan PR #X]."`

5. **Present Completion**:
   ```
   Implementation Complete for Issue #{number}
   
   **Summary:**
   - Steps implemented: {N}/{N}
   - Commits created: {N} (1 per step)
   - Automated verification: ✅ All passed
   - Manual verification: [Status]
   
   **PR Created**: #{PR_NUMBER} - [Implement: {Issue Title}](#{number})
   
   **Next Steps:**
   1. Review the Implementation PR
   2. Perform final manual verification if needed
   ```

## Resuming Work

If the plan has existing checkmarks:
- Trust that completed steps are done
- Pick up from the first unchecked step
- Verify previous work only if something seems off
- Read previous commits to understand what was done

## Important Guidelines:

1. **Follow the Plan Strictly**:
   - Plan is a contract - don't deviate without approval
   - 1 step = 1 commit (atomic commits)
   - Verify each step before proceeding

2. **Quality Over Speed**:
   - Take time to implement correctly
   - Run all verification checks
   - Don't skip steps or rush

3. **Communication**:
   - Report issues immediately
   - Ask for clarification when needed
   - Document deviations clearly

4. **Testing**:
   - Run all automated tests
   - Follow manual verification steps
   - Ensure no regressions

## Critical Requirements:

- **YOU MUST**: Verify Plan PR is approved before starting
- **YOU MUST**: Follow step order from plan
- **YOU MUST**: Create 1 commit per step
- **YOU MUST**: Run all success criteria before proceeding
- **YOU MUST**: Get approval for plan changes before major deviations

## Relationship to Workflow:

This command is the **Implementation Phase**:
1. ✅ Research Phase → `docs/thoughts/issue-XXX/research-1-code.md`
2. ✅ Plan Phase → `docs/thoughts/issue-XXX/plan.md` + Plan PR (approved)
3. ✅ Implementation Phase (this command) → Step-by-step implementation (1 step = 1 commit)
4. ⏭️ Validation Phase (`/validate_plan`) → Verify implementation matches plan
