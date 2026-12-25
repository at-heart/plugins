# At Heart

Ask about your colleagues and their performance reviews in [At Heart](https://atheart.co), from a conversation.

## What it does

The plugin connects your assistant to your At Heart account. It can look up a colleague (name, job title, manager and start date) and list performance reviews (who a review is about, its status, its due date and its meeting date). It reads only: nothing in At Heart is changed, and feedback, scores, review guides and summaries are never returned.

You see what your own At Heart account may already see. An owner or admin sees the reviews of the organization, a manager those of the people who report to them, and everyone the reviews they lead themselves.

## Use it

Install the plugin, then connect At Heart when your assistant asks: you sign in with the Slack or Microsoft account you use for At Heart and approve the connection once.

In Claude Code:

```
/plugin marketplace add at-heart/plugins
/plugin install atheart@at-heart
```

Then ask, for example:

- When was Wesley's last performance review?
- Which performance reviews are due in the coming weeks?
- Who does Wesley report to, and when did he start?

## Data

Your questions go to your assistant as usual. To answer them it calls At Heart's server at `https://atheart.co/api/mcp` with the name you asked about, and At Heart sends back the matching colleagues or reviews, which become part of your conversation with the assistant. The plugin stores nothing itself and sends nothing anywhere else.

Access ends when you disconnect At Heart in your assistant, when you sign out of At Heart, or when you leave the organization. See At Heart's [privacy policy](https://atheart.co/privacy).

## License

[MIT](LICENSE). The At Heart name and logo are trademarks of At Heart B.V. and are not covered by that license.
