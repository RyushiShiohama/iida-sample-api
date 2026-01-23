# Runbook - Operations Guide

## Development Commands

**TODO**: Define your project-specific development commands here.

### Start Development Server
```bash
# Example
npm run dev
```

### Run Tests
```bash
# Example
npm test
```

### Linting
```bash
# Example
npm run lint
```

### Build
```bash
# Example
npm run build
```

## AI Development Workflow Commands

**Research Phase**:
```bash
/research_codebase #123        # Code Research (required)
/research_external #123        # External Research (optional)
```

**Plan Phase**:
```bash
/create_plan_pr #123           # Create Plan PR
/iterate_plan #123             # Update Plan PR based on feedback
```

**Implementation Phase**:
```bash
/implement_plan #123           # Implement approved plan (1 step = 1 commit)
/validate_step #123            # Validate each step
/plan_change_request #123      # If plan deviation needed
```

**Validation Phase**:
```bash
/global_validation #123        # Global validation after all steps
/validate_plan #123            # Final validation against plan
```

**Documentation**:
```bash
/describe_pr                   # Generate PR description
/create_handoff #123           # Create handoff document
/resume_handoff #123           # Resume from handoff
```

## Troubleshooting

### Common Issues

**TODO**: Document project-specific troubleshooting steps.

**Build/Compilation Errors**:
- Check for missing dependencies
- Verify environment configuration
- Clear build cache if needed

**Test Failures**:
- Reset test database/fixtures
- Check test data setup
- Review test environment configuration

**Linting Errors**:
- Run auto-fix if available
- Check linter configuration

### AI Workflow Issues

**Plan PR Not Found**:
- Verify Issue number is correct
- Check if Plan PR was created: `gh pr list --search "plan issue-123"`

**Validation Failures**:
- Check validation results: `docs/thoughts/issue-XXX/validation.md`
- Review automated verification logs
- Fix issues before proceeding

## Common Tasks

### Creating a New Feature

1. Create GitHub Issue using template
2. AI researches: `/research_codebase #123`
3. AI creates Plan PR: `/create_plan_pr #123`
4. Review and approve Plan PR
5. AI implements: `/implement_plan #123`
6. AI validates: `/global_validation #123`
7. Review implementation PR
8. Merge and deploy

### Updating Existing Feature

1. Create Issue describing changes needed
2. Follow same workflow as new feature
3. Check existing implementation in codebase
4. Update tests if behavior changes

### Hotfix

1. Create Issue with "hotfix" label
2. Skip Plan PR (if critical) or create abbreviated plan
3. Implement and validate
4. Deploy immediately
5. Document in `decisions.md`

## Environment Variables

**TODO**: Document required environment variables.

```bash
# Example
DATABASE_URL=...
API_KEY=...
```

## Deployment

**TODO**: Document deployment process.
