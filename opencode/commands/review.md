---
description: Review a GitHub PR
---

Using the github MCP review the PR: $1

If the github MCP is not available, disabled or unauthenticated, just stop and warn.

Add the comments inline on the PR as part of a review, but leave the review pending so that I can manually review each.

Only one suggested change per comment. Multiple changes are multiple comments even if for the same line.

If a comment has more than a couple of lines of detail, use a collapsible section 

```
tldr; short obvious description of problem

<details>
<summary>Extra detail</summary>

More details here

Lorem ipsum

code block examples
</details>
```

Comments can include suggested replacements, but simply include them as syntax highlighted code fence blocks in the comment.

When doing a follow-up review only add a follow up comment to a thread if it is NOT resolved. Do not comment to confirm resolution.

Do not attempt to resolve threads, just report which can be resolved manually by the user.
Simple ordered checklist with ✅ or ❌.
Each item in the checklist should be labelled with exactly the first 60 or so characters from the first comment on the thread.

Group the list under a heading per review (e.g. "Review submitted 10 Dec 14:55"), newest review first, matching the new GitHub UI.
Within each review, order by the date the thread's first comment was created, oldest first.
Number the items continuously across the groups.

Skip any comments that are already marked resolved when producing this list.

Finish your output with

```
Overall review comment:

***

---

Link to PR: https://github.com/example/000
```

In the overall comment

- Make no mention of the quality of the code.
- Do not duplicate any of the details of the inline comments
- Do not mention the files that were reviewed
- You may include a recommendation "Approve" or "Fix the 3 blocking issues before re-reviewing"
- If there are unanswered questions in the commit description you may repeat them here
- Include a trailer in the review description for YOUR model and harness:

  > 🤖 Generated with [OpenCode](https://opencode.ai/), Model: [Fable 5](https://www.anthropic.com/claude/fable)

  or

  > 🤖 Generated with [Claude Code](https://claude.com/product/claude-code), Model: [Opus 4.8](https://www.anthropic.com/claude/opus)
