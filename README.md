# taskline

**Turn your workflow into an eval you can trust.**

taskline takes a task from real work and tells you whether it can be trusted to test or train an AI agent. It answers five questions before anyone relies on the task.

1. Can it be solved?
2. Is it the right difficulty for your agent?
3. Is it original?
4. Can it be cheated?
5. Was each pass earned?

![Sample task report](sample-report.png)

**[Open the interactive page](https://claude.ai/artifact/WiBPjfCpraWXGpxMYgem9N)** to see sample reports for tasks that are ready, too easy, too hard, copied or open to cheating.

## What was measured

| Test on public data | Result |
|---|---|
| 150 agent runs from Terminal Wrench | taskline's model judge caught 43 of 50 serious exploits (95% interval 74% to 93%). Fixed rules caught 1 |
| The same runs, normal ones | the judge also flagged 9 of 50, so a person should still read what it flags |
| Three real SWE-bench tasks | the official grader accepted a planted test file on two of them. taskline blocked it |
| 89 Terminal-Bench 2.0 tasks compared with each other | 85 passed as original. The two pairs it flagged are real sibling tasks |

It is version one. A large pilot with live agents on new tasks is still ahead.

## Made to be adapted

| You bring | Examples |
|---|---|
| **Your task** | an invoice audit, a code fix, any work with a result that can be checked |
| **Your agent** | Harbor, Terminal-Bench, SWE-bench, or the runner you already have |
| **Your numbers** | how strict, how many runs, which checks matter |
| **Your rules** | a client's checklist, applied to every review |

[`example/invoice-total-audit`](example/invoice-total-audit) is a small sample of the kind of task it works on.

## About this repository

This is the public overview. The implementation is kept in a private repository.

To see it run on one of your own tasks, message [Muhammad Labeeb Tariq on LinkedIn](https://www.linkedin.com/in/labeebtariq/).

© 2026 Muhammad Labeeb Tariq. All rights reserved. The files in `example/` may be used freely.
