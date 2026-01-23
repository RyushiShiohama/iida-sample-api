# AI-Driven Development Workflow

**CRITICAL**: This document defines the AI-driven development workflow. All AI interactions must follow these guidelines.

## Architecture Overview

**TODO**: Define your project's architecture here.

- **Backend**: [Technology stack]
- **Frontend**: [Technology stack]
- **Package Managers**: [e.g., npm, bundler, pip]
- **Testing**: [Testing frameworks]
- **Linting**: [Linting tools]

## Development Workflow (AI-Driven)

**CRITICAL**: Follow this workflow strictly - Research → Plan → Implement → Validate

### Phase 1: Research
- `/research_codebase #123` - Code Research (required)
- `/research_external #123` - External Research (optional, only if needed)

### Phase 2: Plan
- `/create_plan_pr #123` - Create Plan PR (contract for implementation)
- Plan PR must be approved before implementation

### Phase 3: Implement
- `/implement_plan #123` - Implement approved plan
- **1 step = 1 commit** (atomic commits)
- Each step must pass automated verification before proceeding

### Phase 4: Validate
- `/validate_step #123` - Validate each step
- `/global_validation #123` - Global validation after all steps complete

## Important Rules

**YOU MUST**:
- Never start implementation before Plan PR is approved
- Create 1 commit per step in the plan
- Run all automated verification before proceeding
- Document plan deviations in `/plan_change_request`

**YOU MUST NOT**:
- Make changes outside the approved plan without updating Plan PR first
- Skip verification steps
- Create multiple commits for one step

## Document Structure

All research, plans, and decisions are stored in:
- `docs/thoughts/issue-{number}/research-1-code.md` - Code Research
- `docs/thoughts/issue-{number}/research-2-external.md` - External Research (optional)
- `docs/thoughts/issue-{number}/plan.md` - Implementation Plan
- `docs/thoughts/issue-{number}/validation.md` - Validation Results
- `docs/thoughts/issue-{number}/decisions.md` - Human Decision Log

## Testing Commands

**TODO**: Define your project-specific testing commands here.

Example format:
```bash
# Tests
npm test

# Linting
npm run lint

# Type Check
npm run typecheck

# Build
npm run build
```

## Coding Standards

See `docs/coding-standards.md` for detailed rules. Key principles:
- Follow existing patterns in codebase
- Write tests for business logic changes
- Use Conventional Commits format
- Document decisions in `decisions.md`

## Reference Documents

- Architecture: `docs/architecture.md`
- Runbook: `docs/runbook.md`
- AI Workflow: `docs/ai-workflow.md`
- Coding Standards: `docs/coding-standards.md`
