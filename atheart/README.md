# At Heart

Ask about your organization's employees and their performance reviews in [At Heart](https://atheart.co), from a conversation.

## What it does

The plugin connects your assistant to your At Heart account. It can:

- read what At Heart holds about the employees in your team: name, contact details, job title, department, manager, start date, contract, salary, birthdate and more;
- look up any employee of your organization by name, with their job title and manager;
- list performance reviews, including the next one of employees who have none open: who a review is about, its status, its due date and the day it takes place, which is an estimate until the meeting is planned;
- read a review's progress: who attends, who was asked for feedback and who gave it, and when each step was taken;
- read what a review holds: its summary, its guide with the strengths, areas for improvement, scores and goals, and the feedback forms its reviewers submitted.

It reads only: nothing in At Heart is changed.

You see what your role in At Heart allows. An owner or admin sees every employee's profile and the reviews of the organization, a manager those of the people who report to them, and everyone the reviews they lead themselves. Both can look up any employee's name, job title and manager. A regular employee does not sign in to At Heart and cannot connect. A review's guide is for whoever leads it and for owners and admins; its summary also for the reviewee once it was sent to them.

## Use it

Install the plugin, then connect At Heart when your assistant asks: you sign in with the Slack or Microsoft account you use for At Heart and approve the connection once.

In Claude Code:

```
/plugin marketplace add at-heart/plugins
/plugin install atheart@atheart
```

Then ask, for example:

- What does At Heart know about my team so far, and what should I set up next?
- Which performance reviews are coming up?
- Whose birthday is coming up next?
- Who is on my team, and when did each of them start?

## Data

Your questions go to your assistant as usual. To answer them it calls At Heart's server at `https://atheart.co/mcp` with the name or the review you asked about, and At Heart sends back the matching employees or reviews, which become part of your conversation with the assistant. For a review that can include what named reviewers wrote and scored in their feedback. The plugin stores nothing itself and sends nothing anywhere else.

Access ends when you disconnect At Heart in your assistant, when you sign out of At Heart, or when you leave the organization. See At Heart's [privacy policy](https://atheart.co/privacy).

## License

[MIT](LICENSE). The At Heart name and logo are trademarks of At Heart B.V. and are not covered by that license.
