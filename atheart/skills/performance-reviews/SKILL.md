---
name: performance-reviews
description: Answer questions about colleagues and their performance reviews in At Heart. Use when the user asks who a colleague is, what their job title is, who they report to or when they started, when someone's performance review is due, planned or was last held, or what a review holds, such as strengths, areas for improvement, scores, goals, the summary or the feedback someone gave.
---

At Heart is where the user's organization keeps its team and its performance reviews. Its connector has five tools, all read-only. They return what the connected person may see in At Heart and nothing more.

## Which tool to use

- `find_colleague` for questions about a person: their job title, who they report to, when they started. It takes a name or a part of one.
- `list_performance_reviews` for which reviews there are and when: when one is due, when its meeting is planned, when the last one was held. Pass the colleague's name to narrow the list, or leave it out to list every review the person may see. Each review comes with an `id`, which the three tools below take.
- `get_performance_review_summary` for what a review concluded: the summary's text, the overall score, the strengths and areas for improvement in short, and the goals that were agreed.
- `get_performance_review_guide` for the full picture of a review: strengths and areas for improvement with their explanation, scores and quotes from the feedback, how the colleague scored themselves against how others scored them, the scores per competency and over earlier reviews, and the goals.
- `get_performance_review_feedback` for what one reviewer answered: every statement and open question with its score and written explanation, per reviewer.

A question about what is in a review takes two calls: `list_performance_reviews` with the colleague's name to find the review and its `id`, then one of the three tools. Never ask the user for an id and never show one.

Start with the summary for a review that was held, and with the guide when the user asks for more than the summary gives, for scores or for what people said. Use the feedback forms only when the user asks what a particular person answered, or for a review whose guide is not written yet.

## How to read a review's status

A review moves forward through these statuses:

| Status | What it means | What exists |
| --- | --- | --- |
| `due` | The review has opened and its meeting is not planned yet | Nothing yet |
| `scheduled` | The meeting is planned | Nothing yet |
| `feedback` | Feedback is being collected | The forms submitted so far |
| `guide` | The guide is being written | The forms |
| `ready` | The meeting can be held | The forms and the guide |
| `summary` | The meeting was held and its summary is being written | The forms, the guide and a draft summary |
| `approval` | The summary was sent to the colleague to approve | All three |
| `finished` | The colleague approved the summary | All three |

A review has taken place only when its status is `summary`, `approval` or `finished`. A meeting date alone proves nothing: a `scheduled` review has one too, and it can lie in the future. For "the last review", take the latest meeting date among the reviews that have taken place, and say when the next one is planned if the user would want to know.

The due date is the day the review should be held by. The meeting date is when it takes place, in UTC; give it in the review's time zone when the tool returns one.

## How to present a review

- Scores run from 1 to 7. Each comes with a percentage and a sentiment: `veryPositive`, `positive`, `mixed` or `needsAttention`. Say "5 out of 7" and describe the sentiment in plain words; do not show the raw key.
- A strength is a competency that scored positive or better; an area for improvement one that scored below that. Name the competency, give its one-line subtitle, and add the explanation or a quote when the user wants depth.
- A goal has an origin: `suggested` by At Heart, carried over from the `previous` review, or `custom`, added by the manager. The agreed goals are the ones that were kept; lead with those.
- A quote belongs to the reviewer who wrote it. Reviewer roles are `self` (the colleague about themselves), `manager`, `coworker`, `teamMember` (someone who reports to them) and `external` (someone outside the organization).
- This is personal and often sensitive. Report what the review says, in its own wording where it matters, and do not add a judgement of your own about the person. Summarize rather than paste a whole guide or every form.

## When nothing is found

An empty list means that no performance review visible to this person exists in At Heart. Say exactly that. Never say the colleague has had no review: a review may have been held outside At Heart, or be one this person may not see.

When a review's summary, guide or feedback comes back as not visible, it either does not exist yet (see the table above) or is not this person's to see. A guide is only for whoever leads the review and for owners and admins; a summary also for the manager of the colleague's team and, once it was sent, for the colleague; feedback forms never for the colleague they are about. Say that it is not visible to them in At Heart, and what the review's status makes likely. Never fill the gap with a guess.

When `find_colleague` returns nothing, say that nobody by that name is visible in At Heart and ask for the full name or another spelling.

## When several people match

Both name searches match on a part of a name, so "Martin" can return several colleagues. List them with their job titles and ask which one is meant before answering. Never pick one.

## What is not available

Nothing in At Heart can be changed from here: a review cannot be scheduled, moved, completed or approved. Say so when asked, and point the user to At Heart itself.
