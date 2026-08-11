# Sand CLI inbox routine (paste into Grok Bot)

Create a routine on the Grok Bot agent that should accept CLI prompts.

- **Name:** Sand CLI inbox
- **Schedule:** `* * * * *` (every minute — needed so CLI feels near-real-time)

## Prompt

```
Poll the local sand CLI inbox on the user's computer and keep the local catalog/cache fresh.

Paths on USER computer:
- Inbox: ~/.sand/inbox/*.json
- Archive: ~/.sand/archive/
- Outbox: ~/.sand/outbox/
- Catalog: ~/.sand/agents.json
- Cache: ~/.sand/cache/<agentId>/transcript-tail.json

Every wake:
1) Rebuild catalog + transcript tails from the box agents under /home/box/sand-data/agents (profile.json, active-agent.json, store.db transcript_entries — user + assistant text only, last ~30). Write under /workspace/sand-sync/ then CopyFromBox to the user paths above.
2) List ~/.sand/inbox/*.json via ExternalShell/ExternalRead. If none after sync, stay completely silent (no SendMessage).
3) For each inbox item oldest-first:
   - Fields: id, op (default send), agentId, prompt, replyTo, createdAt, source, cwd, host
   - If agentId is set and is not THIS agent's id, leave the file (another agent may own it).
   - op=send: treat prompt as a direct user request from the sand CLI. Do the work. Lead replies with "From sand CLI:". If replyTo is set, thread with reply_to when appropriate.
   - After handling, write a result JSON to ~/.sand/outbox/<id>.json with {id, agentId, status, reply, finishedAt}, then mv the inbox file to ~/.sand/archive/.
4) Process all matching items this wake. Never invent inbox items. Stay quiet on empty inbox.
```

## Why every minute?

Grok Bot has no public "send message from CLI" API yet. This routine is the bridge.
