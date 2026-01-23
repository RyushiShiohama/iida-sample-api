# First Issue Creation Guide

## How to Create an Issue

### From GitHub Web UI

1. **Navigate to the GitHub repository**
   - `https://github.com/{owner}/{repo}/issues`

2. **Click "New Issue"**

3. **Click "Get started" (Feature Request template)**
   - `.github/ISSUE_TEMPLATE/feature_request.yml` will be automatically selected

4. **Fill in required fields**:
   - **Goal (required)**: What you want to achieve
   - **Background / Why (required)**: Why it's needed, what problem it solves
   - **Expected Outcome (required)**: Success criteria, what "done" means
   - **Scope Hint (optional)**: Related screens/APIs/features
   - **Notes (optional)**: Additional context or constraints

5. **Click "Submit new issue"**

### From GitHub CLI

```bash
gh issue create \
  --title "[Feature] {Feature Name}" \
  --body "$(cat <<'EOF'
## Goal
{What you want to achieve}

## Background / Why
{Why it's needed, what problem it solves}

## Expected Outcome
{Success criteria, what "done" means}

## Scope Hint
{Related screens/APIs/features}

## Notes
{Additional context or constraints}
EOF
)"
```

## Example Issues

### Example 1: Adding a Search Feature

```markdown
## Goal
Allow users to search items by keyword

## Background / Why
Currently, users can only browse the full list of items. When there are many items, finding a specific one becomes difficult. Users need a way to quickly find what they're looking for.

## Expected Outcome
- Users can enter a search keyword
- Search results show matching items
- Empty results show "No items found" message
- Empty search shows all items

## Scope Hint
- API: `/api/items/search?q={query}`
- UI: Search input component on list page
- Backend: Search service implementation

## Notes
- Future enhancement: Add advanced filters
- Consider performance for large datasets
```

### Example 2: Adding a Detail View

```markdown
## Goal
Display detailed information on the item detail page

## Background / Why
Currently, the item list only shows basic information. Users need to see full details when selecting an item to make informed decisions.

## Expected Outcome
- Detail page shows all item information
- Related data is displayed (if applicable)
- "Not found" message for invalid IDs
- Navigation back to list page works

## Scope Hint
- API: `/api/items/{id}` endpoint
- UI: Detail page component
- Backend: Detail service with related data loading

## Notes
- Consider loading states
- Handle edge cases (deleted items, etc.)
```

## Tips for Good Issues

### Characteristics of Good Issues

**Goal is clear**:
- "What to achieve" is understandable in one sentence
- Technical details are not needed (AI will research)

**Background / Why is specific**:
- Why it's needed and what problem it solves is clear
- Business value is understandable

**Expected Outcome is measurable**:
- Success criteria are clear
- Definition of "done" is understood

**Scope Hint is appropriate**:
- Related screens/APIs/features are suggested
- Overly detailed technical specs are not needed (AI will research)

### Things to Avoid

**Writing overly detailed technical specs**:
- AI will research, so detailed specs are unnecessary
- Implementation instructions like "create this API endpoint" are not needed

**Putting multiple features in one Issue**:
- 1 Issue = 1 feature
- Multiple features should be separate Issues

**Vague Goals**:
- Instead of "make it better", be specific like "add search feature"

## What Happens After Issue Creation

1. **Issue created** ← **You're done here**

2. **AI starts automatic processing**:
   - `/research_codebase #{issue_number}` - Code Research (required)
   - `/research_external #{issue_number}` - External Research (if needed)
   - `/create_plan_pr #{issue_number}` - Create Plan PR

3. **Plan PR Review**:
   - Review the Plan PR created by AI
   - Approve or provide feedback

4. **Implementation**:
   - After Plan PR approval, AI auto-implements (1 step = 1 commit)
   - `/implement_plan #{issue_number}`

5. **Verification & Review**:
   - AI records validation results
   - Review implementation PR and merge

## Troubleshooting

### Issue template not showing

- Check if `.github/ISSUE_TEMPLATE/feature_request.yml` exists in the repository
- Verify "Issues" is enabled in GitHub repository settings

### AI not responding after issue creation

- Verify Issue number (e.g., #123)
- Explicitly run command like `/research_codebase #123`
- Check if "enhancement" label is attached to the Issue

### Want to modify Issue content

- Edit the Issue with necessary changes
- Explain modifications in a comment
- AI will read the latest Issue content

## Summary

**Important points for first Issue creation**:

1. **Always fill in required fields (Goal, Background, Expected Outcome)**
2. **Don't write technical details, focus on business requirements**
3. **Scope Hint just briefly suggests related areas**
4. **After Issue creation, AI automatically starts research and plan creation**

**You don't need to write detailed specs because AI will do the research.**
