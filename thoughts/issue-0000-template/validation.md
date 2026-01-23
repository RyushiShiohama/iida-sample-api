---
issue_number: 0000
issue_title: "TEMPLATE - Validation Results"
date: YYYY-MM-DDTHH:MM:SS+09:00
git_commit: TEMPLATE_COMMIT_HASH
branch: TEMPLATE_BRANCH
repository: PROJECT_NAME
status: complete
---

# Validation Report: {Issue Title}

**Issue**: #{Issue Number} - [{Issue Title}]({GitHub Issue URL})
**Plan**: `docs/thoughts/issue-{number}/plan.md`
**Implementation PR**: #{PR_NUMBER}
**Date**: {Current date and time}

## Implementation Status

✓ Step 1: [Name] - Fully implemented
✓ Step 2: [Name] - Fully implemented
⚠️ Step 3: [Name] - Partially implemented (see issues)

## Step-by-Step Validation

### Step 1: [Descriptive Name]

**Status**: ✅ Complete

**Automated Verification**:
- ✅ Tests pass: `[test command]`
- ✅ Linting passes: `[lint command]`
- ✅ Type check passes: `[type check command]` (if applicable)
- ✅ Build succeeds: `[build command]` (if applicable)

**Manual Verification**:
- ✅ [Manual test 1]
- ✅ [Manual test 2]

**Issues Found**: None

**Next Steps**: Proceed to Step 2

---

### Step 2: [Descriptive Name]

**Status**: ✅ Complete

[Similar structure...]

---

## Global Validation

### Requirements Verification
- ✅ Goal achieved: [How Goal was met]
- ✅ Expected Outcome met: [How Expected Outcome was verified]
- ✅ Scope Hint addressed: [All items covered]

### Design Validation
- ✅ Architecture decisions still valid
- ✅ No unexpected dependencies introduced
- ✅ Code follows existing patterns

### Performance Impact
- ✅ No performance regression detected
- ✅ Database queries optimized (if applicable)
- ✅ Frontend bundle size within acceptable limits (if applicable)

### Security Impact
- ✅ No security vulnerabilities introduced
- ✅ Authentication/authorization still works correctly
- ✅ Input validation in place
- ✅ Sensitive data handling verified

### Future Risk Assessment
- ⚠️ [Potential risk identified]
- ✅ [Risk mitigated by implementation]

## Automated Verification Results

**TODO**: Document your project-specific automated verification commands.

### Backend (if applicable)
- ✅ Tests pass: `[test command]`
- ✅ Linting passes: `[lint command]`
- ✅ Security check passes: `[security check command]`
- ✅ Database migrations apply cleanly (if applicable)

### Frontend (if applicable)
- ✅ Tests pass: `[test command]`
- ✅ Linting passes: `[lint command]`
- ✅ Type check passes: `[type check command]` (if applicable)
- ✅ Build succeeds: `[build command]`

## Code Review Findings

### Matches Plan
- [Implementation detail that matches plan]
- [File that was changed as planned]
- [Pattern that was followed correctly]

### Deviations from Plan
- ⚠️ [Minor deviation] - Documented in commit message, approved
- ⚠️ [Major deviation] - Plan PR updated and re-approved: [Link to Plan PR update]

### Potential Issues
- ⚠️ [Issue 1] - [Impact and resolution]
- ⚠️ [Issue 2] - [Impact and resolution]

## Manual Testing Results

### Tested Scenarios
- ✅ [Scenario 1] - Passed
- ✅ [Scenario 2] - Passed
- ⚠️ [Scenario 3] - Minor issue found: [Description]

### Edge Cases Tested
- ✅ [Edge case 1]
- ✅ [Edge case 2]

### Browser/Device Testing (if applicable)
- ✅ Chrome - Passed
- ✅ Firefox - Passed
- ✅ Safari - Passed
- ✅ Mobile (iOS/Android) - TODO: Test before production

## Recommendations

- [Recommendation 1] - [Reason]
- [Recommendation 2] - [Reason]

## Sign-off

**Validation Status**: ✅ Complete / ⚠️ Needs Fixes / ❌ Failed

**Validated By**: [AI Agent / Human Reviewer]

**Date**: {Current date}

**Next Steps**: [Proceed to PR review / Fix issues before proceeding / Re-validate after fixes]
