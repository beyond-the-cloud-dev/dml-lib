---
description: Free skills that teach AI coding agents how to save records in one unit of work and mock DML in tests with DML Lib.
aside: false
pageClass: ai-skills-page
---

# AI Skills

Skills are short guides for AI coding agents, such as Claude Code, Cursor, Codex and GitHub Copilot. These skills tell your agent how to save records in one unit of work and mock DML in tests.

They are free and open source (MIT), like the library.

| Skill | What it helps with | Source |
| --- | --- | --- |
| `dml-lib-unit-of-work` | Saving records, parents with children, rollback and partial success | [GitHub](https://github.com/beyond-the-cloud-dev/dml-lib/tree/main/skills/dml-lib-unit-of-work) |
| `dml-lib-testing` | Mocking DML in unit tests | [GitHub](https://github.com/beyond-the-cloud-dev/dml-lib/tree/main/skills/dml-lib-testing) |

<llm-exclude>

<AiSkillExample />

</llm-exclude>

## Install

Run this in the root folder of your Salesforce project. You need Node.js.

```bash
npx skills add beyond-the-cloud-dev/dml-lib
```

The installer asks which agent you use and copies the files to the right folder.

You can also copy the folders from `skills` by hand: to `.claude/skills` for Claude Code, or to `.agents/skills` for Cursor, Codex and GitHub Copilot.

The skills do not install DML Lib itself. For that, see [Installation](/installation).

## Try it

Ask your agent for something like this:

> Create an account with its contacts and a first opportunity in one transaction, and add a test without DML.

The agent picks the right skill on its own. You don't need to name it.

## Update

```bash
npx skills update
```

## Something wrong or missing?

Open an [issue](https://github.com/beyond-the-cloud-dev/dml-lib/issues) or a pull request.

Need help with your project? [Talk to us](https://beyondthecloud.dev/contact?utm_source=dml-lib&utm_medium=docs&utm_campaign=ai-skills).
