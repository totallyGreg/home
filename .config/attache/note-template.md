---
# Attache note template: edit freely. Attache reads this file before writing any OmniFocus task or project note;
# it overrides the plugin default (plugins/attache/docs/reference/note-template.md).
# Sections are written in this order. required: always | review (Your Review tasks) | when-useful
sections:
  - name: Outcome
    required: always
    hint: what is true when it's done, one or two lines
  - name: Done when
    required: always
    hint: checkable criteria; bullets when more than one
  - name: Not in scope
    required: when-useful
    hint: what this deliberately leaves out
  - name: State
    required: always
    hint: dated facts now; at most about 3 lines of history; rewrite in place
  - name: Next action
    required: always
    hint: the one concrete next move; a review links what to look at
  - name: Response
    required: review
    hint: the answer wanted and how to signal it
  - name: Feedback
    required: review
    hint: empty heading for your corrections
  - name: Then
    required: when-useful
    hint: the step after, and whose move it is
  - name: Verify
    required: always
    hint: how to check it, by running something
  - name: Tracker
    required: when-useful
    hint: project notes only; github:owner/repo or another tracker
  - name: Log
    required: when-useful
    hint: link to a session log when the work spans sessions
  - name: Source
    required: always
    hint: where it came from, as a link
---

# Note template

## Writing rules

- Short lines. Bullets for lists. One idea per section.
- Every link is `[Name](url)`, never a bare URL; files as `file:///` named after the file.
- Rewrite a section in place when things change; never append a second State or dated lines at the bottom.
- With a spec elsewhere (an issue, a design doc), each section is one line and links it.
- Order lives in a sequential container, never in a title.

## Reviews

- Review only when the change warrants it (shell startup, auth, anything that can lock you out, a decision only you can make).
- A change to a tracked file is made in place and shown side by side (`nvim -R -d`); approve = commit, reject = checkout.
- In a pane review, "apply" in chat approves. An OmniFocus review task is for reviews that can wait.
- Response: "Complete this task to approve, after writing any corrections under Feedback. Drop it to stop."

## Example

```
Outcome: builders edit through the editor-dev recipes when an LSP exists, and use sed only for trivial cases.

Done when:
- the brief template in orchestration.md says so
- the attache agent mentions it

State: 2026-12-24: merged as [PR #324](https://github.com/totallyGreg/claude-mp/pull/324).

Next action: none; complete.

Verify: the next builder brief contains it.

Source: [Coordinate agents over Rex…](omnifocus:///project/lOwn9rE1n_n)
```
