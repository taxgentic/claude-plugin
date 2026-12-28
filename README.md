# Taxgentic plugins

The Taxgentic plugins for Claude and ChatGPT. To use one, see the [setup guide](https://taxgentic.ai/docs/).

Each plugin has its own branch, because Claude's plugin directory accepts only the Claude plugin's own files.

| Branch | What is on it | Where it goes |
|---|---|---|
| [`claude`](https://github.com/taxgentic/claude-plugin/tree/claude) | The Claude plugin, nothing else | Claude's plugin directory follows this branch and checks every new commit |
| [`openai`](https://github.com/taxgentic/claude-plugin/tree/openai) | The ChatGPT plugin and the workflow that builds its ZIP | [taxgentic-openai.zip](https://github.com/taxgentic/claude-plugin/releases/latest/download/taxgentic-openai.zip), uploaded to OpenAI's portal by hand |
| `main` | This page | Nowhere |

## Rules

- Never merge one of these branches into another.
- Start a change from the branch it belongs to, and open the pull request against that branch, not `main`.
- On `claude`, add only Markdown, text, JSON, YAML, and PNG files. No scripts, no `.github` folder, no ChatGPT files. `claude plugin validate` does not catch these.

## Change the skill

Both plugins use the same `skills` folder. Change it on `claude` first, then copy it.

1. On `claude`: change the skill, raise `version` in `.claude-plugin/plugin.json`, and merge.
2. On `openai`: run `git fetch origin && git restore --source=origin/claude --staged --worktree -- skills`, update `release_notes` in `plugin.json`, and merge with a title that starts with `fix:` or `feat:`.
3. On `openai`: merge the release pull request that opens by itself. The new ZIP is on the release when the Release workflow is done.
4. Upload the ZIP in OpenAI's portal.
