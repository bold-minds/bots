# botz

The Bold Minds plugins for [Claude Code](https://code.claude.com). Each plugin lives in its own repository; this repository is the catalog that installs any of them.

| Plugin | What it does | Repository |
|---|---|---|
| `appz` | Builds software from its design: requirements, milestones, stories and tests-first code, one delivery step at a time. Installs `skillz` with it. | [appz_botz](https://github.com/bold-minds/appz_botz) |
| `skillz` | Write a skill and test it like code, check work against the skills it followed, settle a question or hand it back, capture intent before work, check evidence before calling it done. | [skillz_botz](https://github.com/bold-minds/skillz_botz) |
| `rulez` | Holds every rule Claude is under by the mechanism that actually enforces it: hooks, permissions and gates, each graded A+ to F. | [rulez_botz](https://github.com/bold-minds/rulez_botz) |
| `advize` | Advisor sessions, one per area of your life: life, money, story, business, career. Advises and prepares; never acts on your behalf. | [advize_botz](https://github.com/bold-minds/advize_botz) |

## Install

```
claude plugin marketplace add bold-minds/botz
claude plugin install appz@botz
```

Swap `appz` for `skillz`, `rulez` or `advize`. Each repository also works as its own marketplace; see its README.

## History

Until December 2026 this repository held the `coding` and `foundations` plugins. `foundations`' two skills now live in skillz, and appz replaces `coding`.
