---
name: performance-reviews
description: Answer questions about employees and their performance reviews in At Heart. Use when the user asks who an employee is, what their job title or department is, who they report to, when they started, when their contract ends, when their birthday is or how to reach them, who is on their team, when someone's performance review is due, planned or was last held, or what a review holds, such as strengths, areas for improvement, scores, goals, the summary or the feedback someone gave.
---

At Heart is where the user's organization keeps its team and its performance reviews. Its connector has eight tools, all read-only. They return what the connected person's role in At Heart allows and nothing more: an owner or an admin reads every employee's profile and every review but their own, a manager those of the people who report to them. Both can list every employee of the organization by name, job title and manager.

## Which tool to use

- `get_connected_account` for who is connected: their name, their language, their organization, their role and how far the organization's setup is. Call it when an answer depends on whose view this is, such as "my team" or why somebody is missing from a list, and whenever a question comes back empty or with little data.
- `list_team` for questions about the people in the user's team: their job title, department, manager, contact details, start date, contract, salary, birthdate and the rest of their profile. The team is every employee for an owner or an admin, and the people who report to them for a manager. Pass a name or a part of one for one person. Leave the name out for questions over several people, such as whose birthday is next or whose contract ends soon, and work the answer out from the list.
- `list_employees` for who works at the organization: every employee's name, job title and manager, whatever the user's role, and nothing of their profile. Use it for someone outside the user's team, and for who reports to whom across the organization.
- `list_performance_reviews` for which reviews there are and when: when one is due, when its meeting is planned or estimated, when the last one was held. It also lists the next review of an employee who has none open, as `upcoming`. Pass the employee's name to narrow the list, the statuses to list only those, or leave both out to list every review the person may see. Each review that has opened comes with an `id`, which the four tools below take.
- `get_performance_review` for who takes part in a review and how far it is: its manager, the attendees of the meeting, the reviewers and which of them gave feedback or were reminded, the deadlines, and when and by whom each step was taken.
- `get_performance_review_summary` for what a review concluded: the summary's text, the overall score, the strengths and areas for improvement in short, and the goals that were agreed.
- `get_performance_review_guide` for the full picture of a review: strengths and areas for improvement with their explanation, scores and quotes from the feedback, how the employee scored themselves against how others scored them, the scores per competency and over earlier reviews, and the goals.
- `get_performance_review_feedback` for what one reviewer answered: every statement and open question with its score and written explanation, per reviewer.

A question about what is in a review takes two calls: `list_performance_reviews` with the employee's name to find the review and its `id`, then one of the four tools. Never ask the user for an id and never show one.

Start with the summary for a review that was held, and with the guide when the user asks for more than the summary gives, for scores or for what people said. Use the feedback forms only when the user asks what a particular person answered, or for a review whose guide is not written yet.

## When the setup is not finished

`get_connected_account` returns `onboarding`, with `employeeImport` and `performanceReviews`, each `true` once that step is done.

- While `employeeImport` is `false`, At Heart only holds what Slack or Microsoft provided: names and contact details. Job titles, start dates, birthdates and contracts are missing for everyone.
- While `performanceReviews` is `false`, no performance review opens. The list then holds only `upcoming` reviews, estimated from the employees' contract end and start dates, and it is empty while those dates are missing too.
- When the user asks about something an open step would provide, say what At Heart cannot answer yet and urge them to continue the setup in the workspace at https://atheart.co/home. An owner or an admin can do that; tell a manager to ask one of them.
- When both are `true`, do not suggest any setup.

Answer in the language `get_connected_account` returns as `locale`, unless the user writes in another.

## How to present an employee

- Answer what was asked. An employee's record holds their salary, address, birthdate, gender and nationality: give those only when the user asks for them, never as part of a general answer about the person.
- Dates are `YYYY-MM-DD`. A birthday is the month and day of the birthdate; give an age or a birth year only when asked.
- The salary is the gross monthly salary for a full-time week; `contractHours` are the hours a week the employee works, and `contractType` is `permanent` or `temporary`.
- A field that is missing has no value in At Heart. Say that At Heart does not have it, never that the employee has none.
- `role` is the employee's role in At Heart (`owner`, `admin`, `manager` or `employee`), not their job; `jobTitle` is their job.

## How to read a review's status

A review moves forward through these statuses:

| Status | What it means | What exists |
| --- | --- | --- |
| `upcoming` | The next review of an employee without an open one; At Heart opens it 10 weeks before its due date | Nothing yet, not even an `id` |
| `due` | The review has opened and its meeting is not planned yet | Nothing yet |
| `scheduled` | The meeting is planned | Nothing yet |
| `feedback` | Feedback is being collected | The forms submitted so far |
| `guide` | The guide is being written | The forms |
| `ready` | The meeting can be held | The forms and the guide |
| `summary` | The meeting was held and its summary is being written | The forms, the guide and a draft summary |
| `approval` | The summary was sent to the employee to approve | All three |
| `finished` | The employee approved the summary | All three |

A review has taken place only when its status is `summary`, `approval` or `finished`. A meeting date alone proves nothing: a `scheduled` review has one too, and it can lie in the future. For "the last review", take the latest meeting date among the reviews that have taken place, and say when the next one is planned or estimated if the user would want to know.

The due date is the day the review should be held by. The meeting date is when it takes place, in UTC; give it in the review's time zone when the tool returns one. Until a meeting is planned, `proposedDate` is the day At Heart proposes for it. Present that as an estimate, such as "around 8 February", never as a planned meeting.

## How to present a review

- Scores run from 1 to 7. Each comes with a percentage and a sentiment: `veryPositive`, `positive`, `mixed` or `needsAttention`. Say "5 out of 7" and describe the sentiment in plain words; do not show the raw key.
- A strength is a competency that scored positive or better; an area for improvement one that scored below that. Name the competency, give its one-line subtitle, and add the explanation or a quote when the user wants depth.
- A goal has an origin: `suggested` by At Heart, carried over from the `previous` review, or `custom`, added by the manager. The agreed goals are the ones that were kept; lead with those.
- A quote belongs to the reviewer who wrote it. Reviewer roles are `self` (the employee about themselves), `manager`, `coworker`, `teamMember` (someone who reports to them) and `external` (someone outside the organization).
- This is personal and often sensitive. Report what the review says, in its own wording where it matters, and do not add a judgement of your own about the person. Summarize rather than paste a whole guide or every form.

## When nothing is found

An empty list means that no performance review visible to this person exists in At Heart. Say exactly that. Never say the employee has had no review: a review may have been held outside At Heart, or be one this person may not see. The same holds when the list has only an `upcoming` review: it says when the next one is expected, not that there was none before.

When a review's summary, guide or feedback comes back as not visible, it either does not exist yet (see the table above) or is not this person's to see. A guide is only for whoever leads the review and for owners and admins; a summary also for the manager of the employee's team and, once it was sent, for the employee; feedback forms never for the employee they are about. Say that it is not visible to them in At Heart, and what the review's status makes likely. Never fill the gap with a guess.

When `list_team` returns nothing for a name, look the name up with `list_employees`: a manager's team is only the people who report to them. When that finds the person, give their job title and manager and say that the rest of their profile is not visible to the user in At Heart. When it finds nobody either, say that At Heart has nobody by that name in this organization and ask for the full name or another spelling.

## When several people match

The name searches match on a part of a name, so "Rosa" can return several employees. List them with their job titles and ask which one is meant before answering. Never pick one.

## What is not available

Nothing in At Heart can be changed from here: a review cannot be scheduled, moved, completed or approved. Say so when asked, and point the user to At Heart itself.
