---
name: conventional-comments
description: Write the review of a pull request (or merge request) as labelled comments at their lines plus a short summary that opens with the verdict. Use when the user wants a pull request, merge request, branch or diff reviewed, wants a review written or posted, or asks for another review round. Not for answering review comments.
---

# Writing a Review

The comment format is [Conventional Comments](https://conventionalcomments.org/)
by Paul Slaughter, CC BY 3.0. The project's own review conventions override
these defaults.

## Important Rules

- No AI attribution in the comments or the summary, even when the harness adds
  it by default.
- Post only when asked, pinned to the reviewed commit, as a comment; approve or
  request changes only when asked.
- No em dashes.

## Each Comment

One finding per comment, at its line. One cause in several places is one
finding, at the first place, naming the others.

```markdown
**issue (blocking, security): any user can download any invoice**

**What happens:** `GET /invoices/:id` never checks the owner, so a logged-in
customer who changes the number in the URL gets another customer's address.
**Fix:** load the invoice through `current_user.invoices`.
```

Say what happens and when, why it matters, and the fix. A small comment needs
only its first line. A finding whose line is not in the diff, or that has none,
goes at the end of the summary in the same form.

| Label | When |
|-------|------|
| `issue` | Something is wrong, and you can say when it fails |
| `suggestion` | It works; this would be better, and why |
| `todo` | Small and necessary; blocking if it must be in this change |
| `chore` | A step the project requires before merging, so blocking; link the rule |
| `question` | You suspect a problem but could not confirm it |
| `nitpick` | Taste; never blocking |
| `thought`, `note` | An idea or a fact that asks for nothing; never blocking |
| `praise` | Something worth repeating; only if meant |

Every comment except `praise` has `blocking` or `non-blocking` as its first
decoration. Blocking means it must not merge like this. Add another only if it
helps the author sort: the area (`security`, `test`), or `if-minor` on a
non-blocking change to make only if it stays small.

## The Summary

```markdown
## ❌ FAIL: 1 blocking, 2 suggestions

The export is correct and fast, but it exposes other customers' data.

**Must be fixed**
1. Any user can download any invoice (`src/invoices.py:42`)

**Before merging:** back up the database; the migration drops `old_invoices`

**Not verified:** the PDF layout on a real printer

<sub>Round 1 · commit 1a2b3c4 · checks: 3 of 3 passed</sub>
```

- The findings decide the verdict: FAIL with a blocking one, otherwise
  `✅ PASS: 0 blocking, 2 suggestions`. Suggestions are all other comments that
  ask for something.
- A failed check is a blocking finding unless you show that the change did not
  cause it; name one that still runs under Not verified.
- A question blocks if the harm would be serious were the suspicion true; name
  any other open one under Not verified.
- Before merging names what cannot be undone or must be done first.
- One or two sentences say what matters; the lists point to the comments. Leave
  out a part that would be empty: a PASS may be three lines.
- From round 2 on, what became of each earlier finding comes directly under the
  verdict, before those sentences: fixed, answered, withdrawn or still open. An
  open one counts again but gets no second comment.
