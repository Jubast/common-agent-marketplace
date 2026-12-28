---
name: conventional-commits
description: Commit changes using micro commits with conventional commit messages. Analyzes git diff, groups related files, and commits each group directly using conventional commit messages. Use when the user wants to commit their changes or invokes /commit.
---

# Committing Changes

Commit the changes in the current branch as micro commits with conventional
commit messages. The project's own commit conventions override these defaults.

## Important Rules

- No AI attribution, even when the harness adds it by default: no
  `Co-Authored-By` for an AI or tool, no "Generated with" line, no session or
  task links, no other trailer or marker of AI involvement. The commit
  reads as the human committer's own.
- Subject line only for most changes. A large or complex change may get a body
  of one or two short lines.
- Use imperative mood in the description ("add feature" not "added feature").
- Scope is optional but helpful for larger codebases.
- No em dashes.

## Choose What to Commit

Read the whole diff, staged, unstaged and untracked. Remove debug code
(`console.log`, stray `TODO`s, commented-out code), and leave out anything that
shouldn't be committed (`.env`, credentials, unresolved lockfile conflicts).

## Group and Commit

Each commit is one logical change that a single conventional message describes:
- Files that implement a single feature together
- Files that fix a single bug together
- Configuration changes that belong together
- Test files with their corresponding implementation files
- Refactoring changes that are isolated from feature work

Decide the grouping yourself and commit without asking for approval. Say which
files go in each commit and its message. If the user gives feedback on a commit
afterwards, amend, split or re-commit as needed.

Continue until every change is committed, except what you left out; tell the
user what that was.

## Message Format

`type(optional scope): description`

Types:
- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation only changes
- `style`: Changes that do not affect the meaning of the code (formatting, semicolons, etc)
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `perf`: A code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `build`: Changes that affect the build system or external dependencies
- `ci`: Changes to CI configuration files and scripts
- `chore`: Other changes that don't modify src or test files

Breaking changes get an exclamation mark: `feat!:` or `feat(api)!:`.
