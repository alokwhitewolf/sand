# Wire sand to your Grok Bot agent

1. Install the CLI (`./install.sh` or the curl one-liner in the README).
2. Open **Grok Bot** and select the agent chat that should receive terminal prompts.
3. Create a routine using [ROUTINE.md](./ROUTINE.md).
4. From a terminal:

```bash
sand ls
sand "hi from sand"
sand fetch -n 10
```

Sends are queued in `~/.sand/inbox` and picked up about once a minute.
