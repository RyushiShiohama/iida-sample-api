---
description: Conduct external research (best practices, libraries, APIs) for GitHub Issue and save to docs/thoughts/issue-XXX/research-2-external.md
model: opus
---

# External Research (Research Phase - Step 2, Optional)

You are tasked with conducting external research for a GitHub Issue. This is **Step 2 of the Research Phase** and is **optional** - only needed when:
- No existing patterns found in codebase
- External library/tool selection is needed
- Best practices research is required

## Initial Setup:

When this command is invoked:

1. **If an Issue number is provided** (e.g., `/research_external #123`):
   - Read the GitHub Issue completely
   - Check if `docs/thoughts/issue-{number}/research-1-code.md` exists (Code Research should be done first)
   - Read the Code Research to understand what gaps need external research
   - Proceed to external research

2. **If no Issue number provided**, respond with:
   ```
   I'm ready to conduct external research. Please provide:
   - GitHub Issue number (e.g., #123)
   
   Note: Code Research should be completed first using /research_codebase
   
   Example: /research_external #123
   ```
   Then wait for the user's input.

## When External Research is Needed:

### Use External Research When:
- ✅ Existing codebase has no patterns for this feature
- ✅ External library/tool selection is needed
- ✅ Best practices research is required
- ✅ API documentation or external service integration needed

### Skip External Research When:
- ❌ Code Research found sufficient existing patterns
- ❌ Clear implementation path exists in codebase
- ❌ No external dependencies needed

## Steps to follow:

### Step 1: Understand Context

1. **Read GitHub Issue**:
   - Use `gh issue view {number} --json body,title,number`
   - Extract Goal, Expected Outcome, Scope Hint

2. **Read Code Research results**:
   - Read `docs/thoughts/issue-{number}/research-1-code.md` if it exists
   - Identify gaps that need external research
   - Understand what external information is needed

3. **Determine research scope**:
   - What external libraries/tools could help?
   - What best practices exist for this feature?
   - What API documentation or services are relevant?

### Step 2: Conduct External Research

1. **Use web-search-researcher agent** for external documentation and resources:
   - Search for best practices
   - Find library/tool documentation
   - Research technical trade-offs
   - **IMPORTANT**: Always request LINKS with findings

2. **Search strategies**:
   - Official documentation: "[library name] official documentation [feature]"
   - Best practices: "[feature] best practices [year]"
   - Comparisons: "[option A] vs [option B]"
   - Use site-specific searches for authoritative sources

3. **Gather multiple perspectives**:
   - Search from different angles
   - Find authoritative sources (official docs, recognized experts)
   - Note publication dates for currency

### Step 3: Synthesize External Findings

1. **Organize findings by topic**:
   - Library/tool options with pros/cons
   - Best practices discovered
   - Technical trade-offs
   - Implementation approaches

2. **Prioritize by relevance**:
   - How directly does this address the Issue Goal?
   - What are the trade-offs vs existing patterns?
   - Which option aligns with project constraints?

3. **Note sources**:
   - **CRITICAL**: Include all source URLs
   - Document where information came from
   - Note publication dates for context

### Step 4: Generate Research Document

1. **Create the research document** at `docs/thoughts/issue-{number}/research-2-external.md`:
   - Ensure the directory exists: `docs/thoughts/issue-{number}/`
   - Use the following structure:

```markdown
---
issue_number: {Issue Number}
issue_title: "{Issue Title}"
date: {Current date and time with timezone in ISO format}
git_commit: {Current commit hash}
branch: {Current branch name}
repository: {Repository name}
research_type: external
status: complete
---

# External Research: {Issue Title}

**Issue**: #{Issue Number} - [{Issue Title}]({GitHub Issue URL})
**Date**: {Current date and time with timezone}
**Git Commit**: {Current commit hash}
**Branch**: {Current branch name}

## Research Context

This external research supplements Code Research (see `research-1-code.md`).

### Research Question

[What external information was needed based on Code Research gaps?]

## Summary

[High-level overview of external research findings]

## Detailed Findings

### [Topic 1: Library/Tool Options]

#### Option A: [Library/Tool Name]
**Source**: [Name with link]
**Relevance**: [Why this option is relevant to Issue Goal]
**Pros**:
- [Advantage 1]
- [Advantage 2]

**Cons**:
- [Disadvantage 1]
- [Disadvantage 2]

**Key Information**:
- [Direct quote or finding with link]
- [Specific technical detail]

#### Option B: [Alternative Option]
[Similar structure...]

### [Topic 2: Best Practices]

**Source**: [Name with link]
**Key Practices**:
- [Practice 1 with link]
- [Practice 2 with link]

**Rationale**: [Why these practices matter]

### [Topic 3: Technical Trade-offs]

[Analysis of different approaches with trade-offs]

## Comparison Matrix

| Option | Pros | Cons | Best For |
|--------|------|------|----------|
| Option A | ... | ... | ... |
| Option B | ... | ... | ... |

## Recommendations

Based on external research and codebase context:

**Recommended Approach**: [Option/Approach]
**Reasoning**: [Why this aligns with Issue Goal and project constraints]

**Alternative Consideration**: [Other option if constraints change]

## Source References

**CRITICAL**: All external sources must be documented with URLs:

1. [Source Name](URL) - [Brief description]
2. [Source Name](URL) - [Brief description]
3. [Source Name](URL) - [Brief description]

## Integration Considerations

[How external findings integrate with existing codebase patterns from Code Research]

## Next Steps

This research completes the Research Phase. Next:
1. Review both Code Research and External Research
2. Proceed to Plan Phase: `/create_plan_pr #{Issue Number}`
```

### Step 5: Present Findings

1. **Present a concise summary**:
   ```
   External Research Complete for Issue #{number}
   
   Research saved to: `docs/thoughts/issue-{number}/research-2-external.md`
   
   Key Findings:
   - [Library/Tool option discovered]
   - [Best practice found]
   - [Trade-off identified]
   
   Recommendations:
   - [Recommended approach with reasoning]
   
   All sources documented with URLs in the research document.
   
   Next Steps:
   - Review both research documents
   - Proceed to Plan Phase: `/create_plan_pr #{number}`
   ```

## Important Guidelines:

- **Source documentation**: ALWAYS include URLs for all external sources
- **Authoritative sources**: Prioritize official documentation and recognized experts
- **Currency**: Note publication dates when relevant
- **Trade-offs**: Always present multiple options with pros/cons
- **Integration**: Connect external findings to existing codebase patterns
- **Evidence-based**: Base recommendations on concrete findings, not assumptions

## Critical Requirements:

- **YOU MUST**: Include source URLs for every external finding
- **YOU MUST**: Read Code Research first to understand context
- **YOU MUST**: Present multiple options when applicable
- **YOU MUST**: Document trade-offs clearly

## Relationship to Workflow:

This command is **Step 2 of the Research Phase** (optional):
1. ✅ Code Research (`/research_codebase`) → `docs/thoughts/issue-XXX/research-1-code.md`
2. ✅ External Research (this command, if needed) → `docs/thoughts/issue-XXX/research-2-external.md`
3. ⏭️ Plan Phase (`/create_plan_pr`) → Uses both research documents to create Plan PR
