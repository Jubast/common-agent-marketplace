---
name: conventional-comments
description: Write the review of a pull request (or merge request) as labelled comments at their lines plus a short summary that opens with the verdict. Use when the user wants a pull request, merge request, branch or diff reviewed, wants review comments written or posted, or asks for another review round.
---

# Writing a Review

Write a review whose author sees at once what must change, where, and why. The
comment format is [Conventional Comments](https://conventionalcomments.org/).
The project's own review conventions override these defaults.

## Important Rules

- No AI attribution in the comments or the summary, even when the harness adds
  it by default.
- Say each thing once: the detail is at the line, the summary points to it.
- No em dashes.

## Each Comment

One finding per comment, at the line it is about:

```markdown
**issue (blocking, security): any user can download any invoice**

**What happens:** `GET /invoices/:id` never checks the owner, so a logged-in
customer who changes the number in the URL gets another customer's address.
**Fix:** load the invoice through `current_user.invoices`.
```

Say what happens and when, why it matters, and the fix. A small comment needs
only its first line. A finding without a line goes into the summary in the same
form.

| Label | When |
|-------|------|
| `issue` | Something is wrong, and you can say when it fails |
| `suggestion` | It works; this would be better, and why |
| `todo` | Small and necessary, such as a missing changelog entry |
| `chore` | A step the project's process requires before merging; link the rule |
| `question` | You suspect a problem but could not confirm it |
| `nitpick` | Taste; never blocking |
| `thought`, `note` | An idea or a fact that asks for nothing; never blocking |
| `praise` | Something worth repeating; only if meant |

Every comment except `praise` has `blocking` or `non-blocking` as its first
decoration. Blocking means it must not merge like this; a preference never is.
Add another only if it helps the author sort: the area (`security`, `test`), or
`if-minor` for a change to make only if it stays small.

## The Summary

```markdown
## ❌ FAIL: 1 blocking, 2 suggestions

The export is correct and fast, but it exposes other customers' data.

**Must be fixed**
1. Any user can download any invoice (`src/invoices.py:42`)

**Not verified:** the PDF layout on a real printer

<sub>Round 1 · commit 1a2b3c4 · checks: 3 of 3 passed</sub>
```

- The findings decide the verdict: FAIL with a blocking one, otherwise
  `✅ PASS: 0 blocking, 2 suggestions`. Suggestions are all other comments that
  ask for something.
- One or two sentences on what matters, not a retelling of the change.
- Leave out a part that would be empty. A PASS may be three lines.
- From round 2 on, the first thing under the verdict, before those sentences, is
  what became of each earlier finding: fixed, still open or withdrawn. An open
  one counts again.
