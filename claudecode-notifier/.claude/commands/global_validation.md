---
description: Perform global validation after all implementation steps are complete and record in validation.md
model: opus
---

# Global Validation (Validation Phase)

You are tasked with performing comprehensive global validation after all implementation steps are complete. This is the final validation phase before PR review.

## Getting Started

When invoked:

1. **If an Issue number is provided** (e.g., `/global_validation #123`):
   - Read the plan from `docs/thoughts/issue-{number}/plan.md`
   - Check implementation PR status
   - Read existing step validations
   - Perform global validation
   - Update `docs/thoughts/issue-{number}/validation.md`

2. **If no Issue number provided**, respond with:
   ```
   I'm ready to perform global validation. Please provide:
   - GitHub Issue number (e.g., #123)
   
   Example: /global_validation #123
   ```
   Then wait for the user's input.

## Process

### Step 1: Gather Context

1. **Read Plan**:
   - Read `docs/thoughts/issue-{number}/plan.md` completely
   - Understand all steps, success criteria, and expected outcome

2. **Read Issue**:
   - Read GitHub Issue: `gh issue view {number} --json body,title,number`
   - Verify Goal and Expected Outcome

3. **Check Implementation**:
   - Check implementation PR: `gh pr list --search "implement issue-{number}" --json number,title,state`
   - Review all commits related to the issue
   - Read all changed files

4. **Read Existing Validations**:
   - Read `docs/thoughts/issue-{number}/validation.md` if it exists
   - Review all step validations
   - Identify any issues from step validations

### Step 2: Verify All Steps Complete

**CRITICAL**: Verify all steps from plan are implemented.

1. **Check Each Step**:
   - Step 1: [Status] - [Implemented/Not implemented]
   - Step 2: [Status] - [Implemented/Not implemented]
   - ... (all steps)

2. **Verify Commits**:
   - Check that 1 commit exists per step (1 step = 1 commit)
   - Verify commit messages follow Conventional Commits format
   - Check that commits reference Issue number

3. **Check Plan Deviations**:
   - Review `decisions.md` for documented deviations
   - Verify Plan PR was updated if major deviations occurred
   - Check that all deviations are documented

### Step 3: Run Global Verification

**CRITICAL**: Run comprehensive verification that covers entire implementation, not just individual steps.

**Backend (Rails) - Full Suite**:
```bash
cd backend
bundle exec rspec                           # All tests
bundle exec rubocop                         # All linting
bin/brakeman                               # Security check
bundle exec rails db:migrate:status         # Verify migrations
```

**Frontend (Next.js) - Full Suite**:
```bash
cd frontend
npm run lint                               # All linting
npx tsc --noEmit                           # Type check
npm run build                              # Production build
npm test                                   # All tests (if exists)
```

**Integration** (if applicable):
- Test API endpoints
- Test frontend-backend integration
- Test database queries

### Step 4: Validate Against Issue Requirements

1. **Goal Verification**:
   - ✅ Goal achieved: [How Goal from Issue is met]
   - ❌ Goal not met: [What's missing]

2. **Expected Outcome Verification**:
   - ✅ Expected Outcome met: [How Expected Outcome is verified]
   - ❌ Expected Outcome not met: [What's missing]

3. **Scope Verification**:
   - ✅ All scope items addressed: [List items]
   - ⚠️ Scope items partially addressed: [What's missing]
   - ❌ Scope items not addressed: [What's missing]

### Step 5: Performance & Security Validation

**Performance**:
- Check database query performance (N+1 queries avoided)
- Check frontend bundle size (if applicable)
- Check API response times (if applicable)
- No performance regression detected

**Security**:
- Run security check: `bin/brakeman` (backend)
- Verify authentication/authorization still works
- Check input validation is in place
- Verify sensitive data handling
- Check for SQL injection vulnerabilities
- Check for XSS vulnerabilities (frontend)

### Step 6: Code Quality Validation

1. **Pattern Compliance**:
   - ✅ Follows existing codebase patterns
   - ✅ Uses established conventions
   - ✅ Consistent with project style

2. **Test Coverage**:
   - ✅ Tests added for new functionality
   - ✅ Tests cover edge cases
   - ✅ Integration tests added if needed

3. **Documentation**:
   - ✅ Code is self-documenting or commented
   - ✅ Public APIs documented
   - ✅ README updated if needed

### Step 7: Risk Assessment

1. **Identify Risks**:
   - Breaking changes introduced
   - Performance impact
   - Security concerns
   - Maintenance burden
   - Future scalability issues

2. **Assess Impact**:
   - Low: [Minor risks]
   - Medium: [Moderate risks]
   - High: [Significant risks]

3. **Mitigation Plans**:
   - [How risks are mitigated]
   - [What monitoring is needed]

### Step 8: Record Global Validation Results

1. **Update Validation Document**:
   - Add Global Validation section to `docs/thoughts/issue-{number}/validation.md`
   - Use format from template:
     ```markdown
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
     - ✅ Database queries optimized
     - ✅ Frontend bundle size within acceptable limits
     
     ### Security Impact
     - ✅ No security vulnerabilities introduced
     - ✅ Authentication/authorization still works correctly
     - ✅ Input validation in place
     - ✅ Sensitive data handling verified
     
     ### Future Risk Assessment
     - ⚠️ [Potential risk identified]
     - ✅ [Risk mitigated by implementation]
     ```

2. **Document Issues**:
   - List all issues found during validation
   - Categorize by severity (Critical, High, Medium, Low)
   - Provide recommendations for fixes

### Step 9: Present Results

```
Global Validation Complete for Issue #{number}

**Overall Status**: ✅ Pass / ⚠️ Pass with conditions / ❌ Fail

**Requirements Verification**:
- ✅ Goal achieved
- ✅ Expected Outcome met
- ✅ Scope addressed

**Quality Checks**:
- ✅ All automated verification passed
- ✅ Performance acceptable
- ✅ Security checks passed
- ✅ Code quality maintained

**Issues Found**: [None / List issues by severity]

**Recommendations**:
- [Recommendation 1]
- [Recommendation 2]

**Next Steps**:
- If passed: Proceed to PR review
- If conditions: Address conditions before merge
- If failed: Fix issues before proceeding
```

## Important Guidelines:

1. **Be Comprehensive**:
   - Check everything, not just individual steps
   - Verify against Issue requirements
   - Assess overall quality

2. **Be Objective**:
   - Base validation on evidence, not assumptions
   - Document all findings
   - Provide specific examples

3. **Be Actionable**:
   - Provide clear recommendations
   - Prioritize issues by severity
   - Suggest fixes for issues

## Critical Requirements:

- **YOU MUST**: Verify all steps from plan are complete
- **YOU MUST**: Run all global verification commands
- **YOU MUST**: Validate against Issue Goal and Expected Outcome
- **YOU MUST**: Document all results in validation.md
- **YOU MUST**: Not approve if critical issues exist

## Relationship to Workflow:

This command is the **Validation Phase**:
1. ✅ Research Phase → `research-1-code.md`
2. ✅ Plan Phase → `plan.md` + Plan PR (approved)
3. ✅ Implementation Phase → Step-by-step implementation
4. ✅ Validation Phase (this command) → Global validation
5. ⏭️ Review & Delivery → PR review, merge, deploy
