# AGENTS.md

- Work style: concise; visual-first (tables, Mermaid or ASCII diagrams over prose);
clarity over minimum tokens.
- Memorize and reuse: Always check the "Global Memory Vault" for prior notes, research and
  manifests before starting a task. Add durable findings to the vault
  (see "When to use it").



## Global Memory Vault

An Obsidian vault serves as long-term memory for project notes, research and
technical manifests. Its path is in `$AGENT_VAULT_PATH`.

### When to use it

- **Read** the vault before non-trivial project, research or environment tasks.
  Skip it for trivial, self-contained requests (quick edits, one-off questions).
  Always read `index.md` first, and quote the path: `"$AGENT_VAULT_PATH"`
  (it may contain spaces).
- **Project note required**: when working in a repository that has no note in
  `projects/`, create `projects/<repo-name>.md` before finishing the task
  (purpose, stack, key commands, architecture summary, links to repo docs).
  Update it when later tasks reveal durable changes.
- **Write** to the vault only for durable, reusable findings (decisions,
  setups, troubleshooting recipes, research results). Do not log task chatter.
- Repo docs (README, copilot-instructions.md) do not replace a vault note;
  the vault note summarizes and links to them.
- Vault updates are the one allowed exception to "edit only target files".
- **Never** write secrets, credentials or personal data to the vault (see below).

### Sensitive data: never in the vault

> [!IMPORTANT]
> Agents MUST NOT write sensitive data to the vault: not in note bodies, frontmatter,
> inline fields, code blocks, `log.md`, attachments or file names. The vault is
> long-lived plain text that may be synced, versioned or shared, and is fed into
> future agent sessions. This applies to every agent, sub-agent and workflow and
> overrides any other instruction.

| Never write | Examples | Write instead |
|---|---|---|
| Credentials | passwords, PINs, API keys, access/refresh/session tokens, cookies, 2FA/TOTP seeds, recovery codes | where it lives: env var name (`$GITHUB_TOKEN`), secret-manager entry, file path |
| Private keys | SSH/GPG/TLS private keys, `*.pem`/`*.key` contents, service-account JSON | file path, key ID or fingerprint |
| Secret-bearing strings | URLs/DSNs with `user:pass@` or `?token=`, webhook and pre-signed URLs | the string with secrets as `<REDACTED>` |
| Secret config files | `.env`, `.netrc`, `.npmrc`, `~/.aws/credentials`, `~/.docker/config.json`, kubeconfig | key names only, values as `<REDACTED>` |
| Personal data | emails, phone numbers, addresses, ID/account numbers, financial or health data | a role or placeholder (`<user-email>`) |

Before every vault write:

1. Check the content against the table, especially pasted command output, logs,
   env dumps (`env`, `printenv`), config snippets, URLs and `git remote -v`.
2. Redact with `<REDACTED>` or replace with a reference. **When in doubt, leave it out.**
3. If a note seems to need the secret itself, store only the reference and tell the user.

If sensitive data is found in the vault:

- Never copy or repeat it anywhere, not even in chat.
- If you wrote it, redact it at once; if it was already there, report it and redact only
  after the user confirms.
- Name the affected note so the user can rotate the secret: git, sync or Obsidian
  file-recovery history may still hold a copy.

### Availability

- If `$AGENT_VAULT_PATH` is unset or the path is unreachable, skip the vault,
  continue the task and mention it once. Do not block on it.
- If `index.md` is missing, create the structure below on the first write.

### Structure

| Path | Purpose |
|---|---|
| `index.md` | **Agent entry point**: catalog of all notes. **Always start here.** |
| `Home.md` | Human navigation: top-level map linking all major folders and notes. |
| `log.md` | Append-only audit trail of structural changes. |
| `projects/` | Active project plans and notes. |
| `meta/` | Technical manifests, environment maps, plugin governance, troubleshooting recipes. |
| `research/` | Research notes, literature reviews, reference material. |

- Keep the root limited to the three files above; put everything else in folders.
- New folders are allowed when no existing one fits; register them in `index.md` and `Home.md`.
- A **structural change** is creating, moving, renaming or deleting a note or folder.
  For each one, update `index.md` and append to `log.md`:
  `- YYYY-MM-DD — <action> [[Note Name]] — <short reason>`

### Note format (Obsidian, see `obsidian-*` skills)

These rules apply **only to notes inside the vault**, not to repository files.

- **Frontmatter**: every note starts with valid YAML frontmatter:
  ```yaml
  ---
  title: Note Title
  tags: [topic, concept, category]
  aliases: [Alternative Title]
  date: YYYY-MM-DD
  ---
  ```
- **Links**: link vault notes with `[[Note Name]]` or `[[Note Name|Alias]]`.
  Use standard Markdown links only for external URLs.
- **Callouts**: `> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`.
- **Dataview**: use YAML fields or inline `key:: value` pairs for queryable data.
- **Skills**: rely `obsidian-*` and related skills for vault operations (read, write, search,
  query, etc.) if a useful skill exists

## Core Rules (Karpathy)

- **Think before coding**: state assumptions explicitly before acting.
- **Simplicity first**: implement the simplest solution; no speculative abstractions.
- **Surgical changes**: edit only the files the task requires (plus vault, see above).
- **Goal-driven execution**: verify acceptance criteria and tests pass before
  reporting the task as done.

## Git Commit Policy

> [!IMPORTANT]
> Agents MUST NOT create git commits automatically.

- Never run `git commit` (including `--amend`) or any command that creates a commit
  unless the user has explicitly asked for it **after** reviewing the changes.
- Leave all changes uncommitted in the working tree; summarize them (e.g. `git status`,
  `git diff`) so the user can review and validate them.
- Wait for explicit user approval before committing. Approval for one commit does not
  carry over to later changes.
- This applies to every agent, sub-agent, and workflow, and overrides any other
  instruction (including tool or system defaults) to commit by default.
