---
description: Validate a single implementation step and record results in validation.md
---

# Validate Step (Step Validation)

You are tasked with validating a single implementation step after it's been completed. This is called after each step in the implementation phase.

## Getting Started

When invoked:

1. **If an Issue number and step number are provided** (e.g., `/validate_step #123 step-1`):
   - Read the plan from `docs/thoughts/issue-{number}/plan.md`
   - Identify the step being validated
   - Check if step was implemented correctly
   - Run automated verification
   - Record results in `docs/thoughts/issue-{number}/validation.md`

2. **If only Issue number provided**, respond with:
   ```
   I'm ready to validate a step. Please provide:
   - GitHub Issue number (e.g., #123)
   - Step number or description (e.g., "step-1" or "Step 1: Add hotel search endpoint")
   
   Example: /validate_step #123 step-1
   ```
   Then wait for the user's input.

## Process

### Step 1: Read Context

1. **Read Plan**:
   - Read `docs/thoughts/issue-{number}/plan.md`
   - Find the step being validated
   - Understand step purpose, changes required, and success criteria

2. **Check Implementation**:
   - Verify step was implemented (check git commits)
   - Read files that were changed
   - Compare implementation to plan

3. **Read Existing Validation**:
   - Check if `docs/thoughts/issue-{number}/validation.md` exists
   - If exists, read it to see previous validations
   - If not, create it using template from `docs/thoughts/issue-0000-template/validation.md`

### Step 2: Run Automated Verification

**CRITICAL**: Run all automated verification commands from the plan's success criteria for this step.

**Backend (Rails)**:
- Tests: `cd backend && bundle exec rspec`
- Linting: `cd backend && bundle exec rubocop`
- Security: `cd backend && bin/brakeman`
- Type check: N/A (Ruby doesn't have compile-time type checking)

**Frontend (Next.js)**:
- Tests: `cd frontend && npm test` (if tests exist)
- Linting: `cd frontend && npm run lint`
- Type check: `cd frontend && npx tsc --noEmit`
- Build: `cd frontend && npm run build`

**Document Results**:
- ✅ Pass: Command executed successfully
- ❌ Fail: Command failed - document error
- ⚠️ Warning: Command passed with warnings - document warnings

### Step 3: Manual Verification (if required)

**If plan specifies manual verification steps for this step**:
- List manual verification items from plan
- Request user to perform manual verification
- Wait for user confirmation
- Document results

**DO NOT** check off manual verification items until user confirms.

### Step 4: Record Results

1. **Update Validation Document**:
   - Add step validation section to `docs/thoughts/issue-{number}/validation.md`
   - Use format from template:
     ```markdown
     ### Step N: [Descriptive Name]
     
     **Status**: ✅ Complete / ⚠️ Partial / ❌ Failed
     
     **Automated Verification**:
     - ✅/❌ Tests pass: `bundle exec rspec` (or `npm test`)
     - ✅/❌ Linting passes: `bundle exec rubocop` (or `npm run lint`)
     - ✅/❌ Type check passes: `npx tsc --noEmit` (frontend)
     - ✅/❌ Build succeeds: `npm run build` (frontend)
     
     **Manual Verification**:
     - ✅/⚠️/❌ [Manual test 1]
     - ✅/⚠️/❌ [Manual test 2]
     
     **Issues Found**: [List any issues or None]
     
     **Next Steps**: [Proceed to next step / Fix issues first / Stop for review]
     ```

2. **Check Off Step in Plan** (if automated verification all passed):
   - Update plan document to mark step as validated
   - Mark automated verification checkboxes as complete

### Step 5: Present Results

```
Step N Validation Complete for Issue #{number}

**Status**: ✅ All checks passed / ⚠️ Warnings found / ❌ Failures found

**Automated Verification**:
- ✅ Tests: Passed
- ✅ Linting: Passed
- ✅ Type Check: Passed
- ✅ Build: Passed

**Manual Verification** (if required):
- [Status of manual verification items]

**Issues Found**: [None / List issues]

**Next Steps**:
- If all passed: Proceed to Step N+1
- If warnings: Review warnings, proceed or fix
- If failures: Fix issues before proceeding
```

## Important Guidelines:

1. **Be Thorough**:
   - Run all verification commands from plan
   - Don't skip any automated checks
   - Document all results

2. **Be Accurate**:
   - Don't mark as passed if any checks fail
   - Document failures clearly
   - Include error messages for failures

3. **Be Specific**:
   - Include file paths and line numbers for issues
   - Reference specific test failures
   - Provide actionable feedback

## Critical Requirements:

- **YOU MUST**: Run all automated verification commands from plan
- **YOU MUST**: Document results in validation.md
- **YOU MUST**: Not proceed to next step if critical failures exist
- **YOU MUST**: Wait for manual verification confirmation before checking off items

## Relationship to Workflow:

This command is used during **Implementation Phase**:
- Called after each step is implemented
- Results feed into global validation
- Validation document is used for final PR review
