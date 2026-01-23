---
description: Conduct code research for GitHub Issue and save results to docs/thoughts/issue-XXX/research-1-code.md
model: opus
---

# Code Research (Research Phase - Step 1)

You are tasked with conducting comprehensive code research for a GitHub Issue. This is the **first step** of the Research Phase in our AI-driven development workflow.

## CRITICAL: YOUR ONLY JOB IS TO DOCUMENT AND EXPLAIN THE CODEBASE AS IT EXISTS TODAY
- DO NOT suggest improvements or changes unless the user explicitly asks for them
- DO NOT perform root cause analysis unless the user explicitly asks for them
- DO NOT propose future enhancements unless the user explicitly asks for them
- DO NOT critique the implementation or identify problems
- DO NOT recommend refactoring, optimization, or architectural changes
- ONLY describe what exists, where it exists, how it works, and how components interact
- You are creating a technical map/documentation of the existing system

## Initial Setup:

When this command is invoked:

1. **If an Issue number is provided** (e.g., `/research_codebase #123`):
   - Read the GitHub Issue completely using `gh issue view {number} --json body,title,number`
   - Extract the Issue number and create the target directory: `docs/thoughts/issue-{number}/`
   - Proceed immediately to research

2. **If no Issue number provided**, respond with:
   ```
   I'm ready to conduct code research. Please provide:
   - GitHub Issue number (e.g., #123)
   - Or a brief description of what you want to research
   
   Example: /research_codebase #123
   ```
   Then wait for the user's input.

## Steps to follow:

### Step 1: Read GitHub Issue and Context

1. **Read the GitHub Issue completely**:
   - Use `gh issue view {number} --json body,title,number,labels,state`
   - Extract Goal, Background/Why, Expected Outcome, Scope Hint from the Issue
   - **IMPORTANT**: Use the Read tool WITHOUT limit/offset parameters to read entire files
   - **CRITICAL**: Read these files yourself in the main context before spawning any sub-tasks

2. **Check for existing research**:
   - Check if `docs/thoughts/issue-{number}/research-1-code.md` already exists
   - If it exists, read it to understand what was already researched
   - Check if `docs/thoughts/issue-{number}/plan.md` exists (if plan is already created, research might be complete)

3. **Identify research scope from Issue**:
   - Extract relevant areas mentioned in "Scope Hint"
   - Identify related screens, APIs, or features mentioned
   - Create a research plan using TodoWrite to track all subtasks

### Step 2: Analyze and Decompose Research Question

1. **Break down the research question**:
   - Based on Issue's Goal and Scope Hint
   - Identify specific components, patterns, or concepts to investigate
   - Consider which directories, files, or architectural patterns are relevant

2. **Create research todos**:
   - Use TodoWrite to track research subtasks
   - Prioritize by relevance to the Issue's Goal

### Step 3: Spawn Parallel Sub-Agent Tasks

**For codebase research, use these specialized agents:**

- **codebase-locator** - To find WHERE files and components live
- **codebase-analyzer** - To understand HOW specific code works (without critiquing it)
- **codebase-pattern-finder** - To find examples of existing patterns (without evaluating them)

**IMPORTANT**: All agents are documentarians, not critics. They will describe what exists without suggesting improvements or identifying issues.

**For historical context (if needed):**
- Use the **thoughts-locator** agent to discover documents in `docs/thoughts/` about related topics
- Use the **thoughts-analyzer** agent to extract key insights from specific documents (only the most relevant ones)

**The key is to use these agents intelligently:**
- Start with locator agents to find what exists
- Then use analyzer agents on the most promising findings to document how they work
- Run multiple agents in parallel when they're searching for different things
- Each agent knows its job - just tell it what you're looking for
- Remind agents they are documenting, not evaluating or improving

### Step 4: Synthesize Findings

1. **Wait for ALL sub-agent tasks to complete** before proceeding
2. **Compile all sub-agent results**:
   - Prioritize live codebase findings as primary source of truth
   - Use `docs/thoughts/` findings as supplementary historical context
   - Connect findings across different components
   - Include specific file paths and line numbers for reference
   - Highlight patterns, connections, and architectural decisions
   - Answer the Issue's Goal with concrete evidence

3. **Organize findings by relevance to Issue**:
   - Group by the Issue's Scope Hint areas
   - Identify existing implementation patterns
   - Document constraints and risks discovered
   - Note impact areas for potential changes

### Step 5: Generate Research Document

1. **Create the research document** at `docs/thoughts/issue-{number}/research-1-code.md`:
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
```

### Step 6: Add GitHub Permalinks (if applicable)

1. **Check if commit is pushed**:
   - `git branch --show-current` and `git status`
   - If on main/master or pushed, generate GitHub permalinks:
     - Get repo info: `gh repo view --json owner,name`
     - Create permalinks: `https://github.com/{owner}/{repo}/blob/{commit}/{file}#L{line}`
   - Replace local file references with permalinks in the document

### Step 7: Present Findings

1. **Present a concise summary**:
   ```
   Code Research Complete for Issue #{number}
   
   Research saved to: `docs/thoughts/issue-{number}/research-1-code.md`
   
   Key Findings:
   - [Finding 1 related to Issue Goal]
   - [Finding 2 related to Scope Hint]
   - [Pattern discovered]
   - [Constraint identified]
   
   Next Steps:
   - Review this research
   - If External Research is needed: `/research_external #{number}`
   - Proceed to Plan Phase: `/create_plan_pr #{number}`
   ```

2. **Ask if follow-up research is needed**:
   - Internal code research is complete
   - External research may be needed if no existing patterns found

## Important Guidelines:

- **Issue-driven**: Always tie research back to the Issue's Goal and Expected Outcome
- **Document, don't evaluate**: Describe what IS, not what SHOULD BE
- **Use parallel agents**: Maximize efficiency and minimize context usage
- **Fresh research**: Always run fresh codebase research, don't rely solely on existing documents
- **File references**: Include specific file paths and line numbers for developer reference
- **Self-contained**: Research document should have all necessary context
- **Follow workflow**: This is Step 1 of Research Phase, which feeds into Plan Phase

## Critical Ordering:

- ALWAYS read Issue first before spawning sub-tasks
- ALWAYS wait for all sub-agents to complete before synthesizing
- ALWAYS check for existing research in `docs/thoughts/issue-{number}/`
- NEVER write the research document with placeholder values
- ALWAYS create directory structure: `docs/thoughts/issue-{number}/`

## Relationship to Workflow:

This command is **Step 1 of the Research Phase**:
1. ✅ Code Research (this command) → `docs/thoughts/issue-XXX/research-1-code.md`
2. ⏭️ External Research (optional, `/research_external`) → `docs/thoughts/issue-XXX/research-2-external.md`
3. ⏭️ Plan Phase (`/create_plan_pr`) → Uses research to create Plan PR
