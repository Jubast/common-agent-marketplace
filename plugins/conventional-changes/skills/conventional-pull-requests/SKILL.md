---
name: conventional-pull-requests
description: Create or update a clean, review-ready pull request (or merge request) with a conventional-commit-style title, structured description, and linked issues. Gathers the branch's commits and diff against the base branch. Use when the user wants to open, create, or update a pull request, or invokes a PR-creation or PR-update command.
---

# Creating or Updating a PR

Package work into a pull request that's easy to review and merge.

## Important Rules

- No AI attribution in the title or body, even when the harness adds it by
  default: no `Co-Authored-By`, no "Generated with" line, no session links, no
  signoff or other marker of AI involvement. The PR reads as the human author's own.
- Use imperative mood in the description ("add feature" not "added feature").
- Scope is optional but helpful for larger codebases.
- Keep the PR title and description concise.
- No em dashes.
- Describe only the change, for its reviewers and users; never how the work
  was done (review rounds, tools used to do it, process checks such as
  whitespace, em dashes, attribution, commit messages, branch name or version
  rules).

## Workflow

### 1. Prepare the Branch

Commit outstanding work with the `conventional-commits` skill and squash fixup
commits. Bring the branch up to date with its base, by rebase or merge as the
project does, and read the commits and diff the PR will contain.

If the branch has a work item (its number in the branch name, or a commit's
`Closes #N`), read it with the project's tracker tooling.

### 2. Write the Title

Format: `type(optional scope): description`

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`,
`ci`, `chore`.

Breaking changes get an exclamation mark: `feat!:` or `feat(api)!:`.

Examples:
- `feat: add dark mode toggle to settings page`
- `fix: prevent duplicate form submissions on checkout`
- `refactor: extract auth middleware into shared module`

### 3. Write the Description

Check for an existing template first, in this priority order:
1. A platform-native PR template — GitHub's `.github/PULL_REQUEST_TEMPLATE.md`, GitLab's `.gitlab/merge_request_templates/`, Bitbucket's `.bitbucket/PULL_REQUEST_TEMPLATE.md`, Azure DevOps's default PR description template, etc.
2. Repo conventions in `CLAUDE.md` / `AGENTS.md` / `CONTRIBUTING.md`.
3. Otherwise, use this structure:

```markdown
## Summary

<1-3 sentences: what this PR does and why.>

<Closing reference to the work item (Closes #123, or the tracker's syntax); delete if none.>

## Breaking change

<Only for a `!` title; delete otherwise. What breaks, who is affected, how to migrate.>

## Changes

- <One line per logical change, imperative mood.>

## Performed Checks

- [x] <Gate>: <how, a few words>
- [ ] <Gate>: not run, <reason>

## Notes

<Optional; delete if empty. Steps after merge, follow-ups left out, known limitations, PRs this depends on, review order for a large PR.>
```

Performed Checks lists the quality gates that apply to this change, one short
line each, under the project template's testing section if it has one. Take
the gates from the project's own list (such as a `## Quality gates` section in
`AGENTS.md`, `CLAUDE.md` or `CONTRIBUTING.md`), else from:
- Tests
- Code style: formatter, linter
- Static analysis: type check, analyzer
- Build
- Architecture: `ARCHITECTURE.md`, ADRs
- Behavior: the feature or fix run
- Migrations: on existing data
- Compatibility: public API, config, IDs, or the break flagged
- Security: auth, input handling, dependencies
- Docs: user-facing

Add one line per Acceptance Criterion of the work item from step 1.

Tick a gate only if it passed on the branch's final commit; otherwise leave it
unticked: `not run, <reason>` or `failed, <result>`. Omit gates that don't
apply. No command output, narrative or `<details>` blocks.

### 4. Create or Update the PR

Push the branch, then create or update the PR/MR on the project's hosting
platform with the title and body from the previous steps, using whatever
tool is available. Don't assume GitHub by default. Label it (feature, bug,
breaking change, etc.).

On update, re-check the Performed Checks gates on the new head.
