---
name: performance-reviews
description: Answer questions about colleagues and their performance reviews in At Heart. Use when the user asks who a colleague is, what their job title is, who they report to or when they started, or when someone's performance review is due, planned or was last held.
---

At Heart is where the user's organization keeps its team and its performance reviews. Its connector has two tools, both read-only. They return what the connected person may see in At Heart and nothing more.

## Which tool to use

- `find_colleague` for questions about a person: their job title, who they report to, when they started. It takes a name or a part of one.
- `list_performance_reviews` for questions about reviews: when one is due, when its meeting is planned, when the last one was held. Pass the colleague's name to narrow the list, or leave it out to list every review the person may see.

A question about a colleague's review needs only `list_performance_reviews` with their name. Call `find_colleague` first only when it is unclear who is meant.

## How to read a review's status

A review moves forward through these statuses:

| Status | What it means |
| --- | --- |
| `due` | The review has opened and its meeting is not planned yet |
| `scheduled` | The meeting is planned |
| `feedback` | Feedback is being collected |
| `guide`, `ready` | The meeting is being prepared |
| `summary` | The meeting was held and its summary is being written |
| `approval` | The summary was sent to the colleague to approve |
| `finished` | The colleague approved the summary |

A review has taken place only when its status is `summary`, `approval` or `finished`. A meeting date alone proves nothing: a `scheduled` review has one too, and it can lie in the future. For "when was the last review", take the latest meeting date among the reviews that have taken place, and say when the next one is planned if the user would want to know.

The due date is the day the review should be held by. The meeting date is when it takes place, in UTC; give it in the user's own time zone when it is known.

## When nothing is found

An empty list means that no performance review visible to this person exists in At Heart. Say exactly that. Never say the colleague has had no review: a review may have been held outside At Heart, or be one this person may not see.

When `find_colleague` returns nothing, say that nobody by that name is visible in At Heart and ask for the full name or another spelling.

## When several people match

Both tools match on a part of a name, so "Martin" can return several colleagues. List them with their job titles and ask which one is meant before answering. Never pick one.

## What is not available

Feedback, scores, review guides and summaries are never returned, and nothing in At Heart can be changed from here. Say so when asked, and point the user to At Heart itself.
