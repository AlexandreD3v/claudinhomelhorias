# Incognito chat versus turning Memory off

**Install destination:** `app-claude` (Claude app on web, Desktop or mobile).

<!-- Source 015. Accessed 2026-12-02 14:17 (America/Sao_Paulo).
     - https://support.claude.com/en/articles/12260368-use-incognito-chats
     - https://support.claude.com/en/articles/11817273-use-claude-s-chat-search-and-memory-to-build-on-previous-context
     Status: NOT tested in the Claude app. pt-BR: claude-app/guias/incognito-vs-memoria-desligada.md -->

Two ways to keep memory out of a conversation. The difference is whether the chat is kept.

| | Incognito (ghost) | Memory off in “+” |
| --- | --- | --- |
| Kept in history | No | Yes |
| Uses / feeds memory | No | No |
| Shows up in past-chat search | No | Yes |
| Works in a project | No (no ghost) | Yes |
| Convert later | No | — |
| Plans | All, including Free | Where memory exists and is on |

## Incognito

1. In a new chat **outside a project**, click the ghost icon in the upper right corner.
2. A black border and the “Incognito chat” label show the mode.
3. Close with the “x”. Once closed, it cannot be reopened: save what matters first.

What applies:

- Not saved to history or memory; past-chat search does not see it; the monthly recap leaves it out (time spent still counts in the “Time spent” chart).
- Not used for training.
- **Still retained** for 30 days (default), or longer under the organization's retention (Enterprise).
- Profile instructions, styles and personal preferences **still** apply.
- With the new Claude experience, Claude can't create files or run code in incognito chats.
- Team and Enterprise: included in organizational data exports and in the Compliance API (Enterprise).

## Just turn Memory off

1. New chat → “+” menu.
2. Turn off **Memory** before the first message (after that it locks; a crossed-out memory icon appears next to the title).

Claude does not use or add to memory in that chat and does not search past chats from it; the chat stays in history and other conversations can find it. In a project, the chat uses neither your memory nor the project's. If memory is already off for your account or organization, or your plan doesn't include it, the option doesn't appear; it doesn't appear in incognito either.

## Which to use

- A subject that should not even stay in history: incognito (keeping the 30-day retention in mind).
- Keep the conversation, without touching memory: Memory off.
- Inside a project: only the second.

## How to test (when testing)

1. Open an incognito chat, say something memorable, close it. In a normal chat, ask Claude to search for it: it should not find it.
2. Open a chat with Memory off, say something else, close it. It should be in history; memory should not record it.

Not tested in this checkout.
