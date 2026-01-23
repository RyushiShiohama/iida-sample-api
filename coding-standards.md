# Coding Standards

## General Principles

**CRITICAL**: Follow existing patterns in the codebase. Consistency is more important than personal preferences.

## Language-Specific Standards

**TODO**: Define language-specific coding standards for your project.

### Style Guide

- Follow the established style guide for your language/framework
- Use automated linting/formatting tools
- Run linters before committing

### Code Patterns

**TODO**: Document your project-specific patterns here.

**Models/Data**:
- [Conventions for data models]

**Controllers/Handlers**:
- [Conventions for request handling]

**Services/Business Logic**:
- [Conventions for business logic]

**Tests**:
- [Conventions for testing]

### Database

- Use migrations for all schema changes
- Add indexes for foreign keys and frequently queried columns
- Avoid N+1 queries

## Commits

### Conventional Commits Format

**CRITICAL**: All commits must follow [Conventional Commits](https://www.conventionalcommits.org/) format:

```
<type>(<scope>): <subject>

[optional body]

[optional footer]
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, missing semicolons, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Examples**:
```
feat(api): Add user search endpoint

Implement user search with filtering by name and email.

Closes #123
```

```
fix(ui): Fix button alignment on mobile

Correct flexbox properties for proper button alignment.

Fixes #456
```

### AI-Driven Development Commits

When implementing from plan:
```
feat(issue-123): Implement Step 1 - Add user search endpoint

Implements Step 1 from plan:
- Add UserSearchService
- Add users#search controller action
- Add tests for search functionality

See docs/thoughts/issue-123/plan.md for details.

Closes #123
```

## Code Review Guidelines

**YOU MUST**:
- Review code for correctness, not style (style is automated)
- Check that tests cover new functionality
- Verify that plan is followed (for AI-generated PRs)
- Ensure no security issues introduced

**YOU MUST NOT**:
- Request style changes that can be auto-fixed
- Block on minor issues (request follow-up PR instead)
- Approve PRs that don't follow the approved plan (without updating Plan PR first)

## Documentation

- Document public APIs
- Add comments for complex business logic
- Keep README files up to date
- Document decisions in `docs/thoughts/issue-XXX/decisions.md`

## Security

- Never commit secrets (use environment variables)
- Run security scanners before committing
- Review dependencies for security vulnerabilities
- Follow OWASP guidelines for web security

## Performance

- Optimize database queries (avoid N+1)
- Use pagination for large datasets
- Implement caching where appropriate
- Monitor performance metrics
