# AI-Driven Development Workflow

**CRITICAL**: This workflow is enforced by AI commands. Deviations must be documented and approved.

## Workflow Overview

```
Issue Created
    ↓
Research Phase
    ├─ Code Research (required)
    └─ External Research (optional, if needed)
    ↓
Plan Phase
    ├─ Create Plan PR
    ├─ Review & Iterate
    └─ Approve Plan PR (contract)
    ↓
Implementation Phase
    ├─ Step 1: [Implementation] → Commit 1
    ├─ Step 2: [Implementation] → Commit 2
    └─ ... (1 step = 1 commit)
    ↓
Validation Phase
    ├─ Step Validation (after each step)
    └─ Global Validation (after all steps)
    ↓
Review & Delivery
    └─ PR Review → Merge → Deploy
```

## Phase Rules

### Research Phase

**YOU MUST**:
- Complete Code Research before creating plan
- Document findings in `docs/thoughts/issue-XXX/research-1-code.md`
- Include External Research only if needed (no existing patterns found)
- Document all source URLs (External Research)

**YOU MUST NOT**:
- Skip research and go straight to plan
- Make assumptions about implementation without researching

### Plan Phase

**YOU MUST**:
- Create Plan PR before implementation
- Wait for Plan PR approval before starting implementation
- Break down implementation into steps (1 step = 1 commit)
- Define success criteria for each step
- Document trade-offs and decisions

**CRITICAL**: Plan PR is a **contract**. Once approved, implementation must follow it strictly.

**Plan Deviations**:
- Minor deviations: Document in commit message, proceed
- Major deviations: **STOP** → Update Plan PR → Get re-approval → Continue

### Implementation Phase

**YOU MUST**:
- Follow approved plan strictly
- Create 1 commit per step
- Run automated verification before proceeding to next step
- Wait for manual verification (if required) before proceeding
- Document plan deviations if they occur

**YOU MUST NOT**:
- Start implementation before Plan PR is approved
- Skip verification steps
- Create multiple commits for one step
- Make changes outside approved plan without updating Plan PR first

### Validation Phase

**YOU MUST**:
- Validate each step as it's implemented
- Run global validation after all steps complete
- Document validation results in `docs/thoughts/issue-XXX/validation.md`
- Fix issues before proceeding

## Exception Handling

### Plan Deviation Required

**If plan can't be followed exactly**:

1. **STOP** implementation immediately
2. Use `/plan_change_request #123` to document deviation
3. Update Plan PR with proposed changes
4. Get re-approval
5. Continue implementation

**CRITICAL**: Never proceed with major plan deviations without updating Plan PR.

### Critical Bug Discovery

**If critical bug is discovered during implementation**:

1. **STOP** implementation
2. Create hotfix Issue
3. Document in `decisions.md`
4. Fix bug first
5. Resume implementation

### Research Insufficient

**If research was insufficient and implementation reveals gaps**:

1. **STOP** implementation
2. Conduct additional research
3. Update `research-1-code.md` or `research-2-external.md`
4. Update Plan PR if needed
5. Resume implementation

## Documentation Requirements

**YOU MUST** document:
- All research findings (`research-1-code.md`, `research-2-external.md`)
- Implementation plan (`plan.md`)
- Validation results (`validation.md`)
- Human decisions (`decisions.md`)

**YOU MUST** store all documents in: `docs/thoughts/issue-XXX/`

## Success Criteria

Workflow is successful when:
- ✅ All phases completed in order
- ✅ Plan PR approved before implementation
- ✅ All steps implemented (1 step = 1 commit)
- ✅ All verification steps passed
- ✅ Validation results documented
- ✅ Final PR approved and merged
