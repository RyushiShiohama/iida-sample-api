---
issue_number: 0000
issue_title: "TEMPLATE - Code Research"
date: YYYY-MM-DDTHH:MM:SS+09:00
git_commit: TEMPLATE_COMMIT_HASH
branch: TEMPLATE_BRANCH
repository: {REPOSITORY_NAME}
research_type: code
status: complete
---

# Code Research: {Issue Title}

**Issue**: #{Issue Number} - [{Issue Title}]({GitHub Issue URL})
**Date**: {Current date and time with timezone}
**Git Commit**: {Current commit hash}
**Branch**: {Current branch name}

## Issue Context

### Goal
{Goal from Issue}

### Expected Outcome
{Expected Outcome from Issue}

### Scope Hint
{Scope Hint from Issue}

## Research Question

Based on the Issue, what existing code, patterns, and constraints are relevant to achieving the Goal?

## Summary

[High-level documentation of what was found, answering the Issue's Goal by describing what exists]

## Detailed Findings

### [Component/Area 1 - from Scope Hint]
- Description of what exists ([file.ext:line](link))
- How it connects to other components
- Current implementation details (without evaluation)
- Relevant patterns found

### [Component/Area 2]
...

## Code References

- `path/to/file.py:123` - Description of what's there
- `another/file.ts:45-67` - Description of the code block

## Existing Implementation Patterns

[Current patterns, conventions, and design implementations found in the codebase that relate to the Issue]

## Constraints and Risks

[Constraints discovered that might affect implementation]
[Potential risks or considerations]

## Historical Context (from docs/thoughts/)

[Relevant insights from previous research or decisions with references]
- `docs/thoughts/issue-XXX/research-1-code.md` - Previous research about X
- `docs/thoughts/issue-YYY/plan.md` - Related implementation plan

## Open Questions

[Any areas that need further investigation or clarification]

## Next Steps

This research is part of the Research Phase. After this:
1. Review this research with stakeholders
2. If External Research is needed, run `/research_external` for issue #{Issue Number}
3. Once research is complete, proceed to Plan Phase using `/create_plan_pr`
