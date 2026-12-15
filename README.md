# Taxgentic for Claude

Research U.S. federal and state tax law with the Taxgentic connector and a skill that helps Claude find, cite, and check the relevant authority. Taxgentic supports research, not tax, legal, or financial advice. Verify the cited sources and the applicable version before relying on a finding.

## Connect and start researching

Open the plugin in Claude and add or connect **Taxgentic** under **Connectors**. Sign in to your Taxgentic account and approve access through OAuth. You do not need an API key or a client secret. On Team and Enterprise, an owner adds the connector for the organization first, and members connect with their own Taxgentic accounts.

In Claude Code, load a local copy with `claude --plugin-dir ./claude-plugin` from its parent folder. Use `/mcp` to connect or check the connection, and `/taxgentic:taxgentic-research` to invoke the skill. See the [Taxgentic setup guide](https://taxgentic.ai/docs/claude/) for account setup and troubleshooting.

Claude can load the skill for any substantive tax question, even one that comes up during another task. The connector covers only U.S. federal and state tax authority. Loading or invoking the skill does not authorize spending credits or sending taxpayer data.

Try: “Find IRC § 280A(g) as applicable to tax year 2025. Quote the operative text and link to the official source.”

Checking your Taxgentic AI balance is free. Tax research lookups require a completed Taxgentic account and a positive balance, and can use credits even when they find nothing. See [Taxgentic billing settings](https://app.taxgentic.ai/settings/billing) for your plan and balance.

## What data the connector sends

The plugin bundle runs no local scripts and collects no telemetry of its own.

Claude sends tool inputs, such as a research question, citation, or keyword query, to `https://mcp.taxgentic.ai`. Taxgentic returns results to Claude. Use only the facts needed for research, such as the tax year, jurisdiction, and taxpayer category. Do not include names, taxpayer IDs, credentials, or copies of returns.

Under the [Taxgentic privacy policy](https://taxgentic.ai/privacy/), Taxgentic uses AI model providers to generate answers and find and rank sources. The policy describes sending questions, earlier conversation turns, and retrieved passages to these providers for processing. Taxgentic logs AI requests and answers, keeps search usage records for billing, and uses hosting, storage, analytics, and error-monitoring providers. Taxgentic also records the connected app and your consent. You can revoke that consent in your Taxgentic account settings.

See the [Taxgentic terms of service](https://taxgentic.ai/terms/) for the conditions that apply to the service.
