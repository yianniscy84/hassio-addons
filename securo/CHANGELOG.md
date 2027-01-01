# Changelog

## 0.30.0-ha

- Sync with upstream Securo v0.30.0 (from v0.29.0)
- Upstream: Brazilian electronic service invoice (NFS-e) support (off by default via `FISCAL_DOCUMENTS_ENABLED=true`), stock split suggestions, link multiple credits to a holding at once, plugin release notes/changelog preview before update, plugin notifications with per-type muting, plugin reports access to holdings/trades, asset classes & allocation targets API, native app OIDC redirect URI support, and 8 new Alembic migrations (176 to 183)
- Upstream: Deleted synced transactions stay deleted, withdrawn bank holdings remain open at last known value, market prices kept on trading day, Pluggy dates normalized to Brazil timezone, and credit card bill accuracy improvements
- Addon: Preserved `fastembed` exclusion for Alpine musl, regenerated `uv.lock`, and re-applied Enable Banking patches (`0002`, `0003`)

## 0.29.0-ha1

- Mask `secret_key`, `db_password`, `pluggy_client_secret`, and `oidc_client_secret` as `password` fields, and add 15 missing entries to `translations/en.yaml`.

## 0.29.0-ha

- Sync with upstream Securo v0.29.0 (from v0.27.0, including v0.28.0)
- Upstream: Holdings dividend/interest Income tab, dashboard month-ahead balance line, locale-aware form amount entry, loan remaining installments, card bill credits, and `pyjwt`/`cryptography 50` migration
- Upstream: Merged `randomUUID` HTTP LAN fallback (`@/lib/random-id`); retired `patches/securo/0004-frontend-agent-chat-http-random-uuid.patch`
- Addon: Preserved `fastembed` exclusion for Alpine musl, regenerated `uv.lock`, and re-applied Enable Banking fixes (`0002`, `0003`)

## 0.27.0-ha1

- App: Add `randomUuid()` fallback (`crypto.getRandomValues`) in `frontend/src/lib/utils.ts` and use it in `chat-panel.tsx` and `chat-attachments.ts` (`patches/securo/0004-frontend-agent-chat-http-random-uuid.patch`) so agent chat works over plain HTTP LAN URLs (e.g. `http://homeassistant.local:8080`) where `crypto.randomUUID` is unavailable

## 0.27.0-ha

- Sync with upstream Securo v0.27.0 (from v0.26.0)
- Upstream: Category-based income vs. money-back rule (credits in non-Income categories reduce spending instead of adding to income), card refund matching, total return on holdings, historical market close backfill, loan yearly readjustments, XLSX imports, category rule conditions, and Enable Banking duplicate-entry folding (#2471)
- Addon: Preserved `fastembed` exclusion for Alpine musl, regenerated `uv.lock`, and re-applied Enable Banking patches (`0002`, `0003`)

## 0.26.0-ha

- Sync with upstream Securo v0.26.0 (from v0.25.0)
- Upstream: Business-day recurring transactions with holiday calendars, auto-detected recurring subscriptions on cards, card bill paid status, debt payoff goals, custom portfolio benchmarks, and joint account deduplication
- Addon: Preserved `fastembed` exclusion for Alpine musl, regenerated `uv.lock`, and re-applied Enable Banking patches (`0002`, `0003`)

## 0.25.0-ha3

- App: Restore `frontend/build/version.ts` and `frontend/build/check-pwa-precache.mjs` required by `vite.config.ts` and `npm run build`

## 0.25.0-ha2

- Addon: Pin `Dockerfile` base images (`BUILD_FROM` and `backend-deps`) to `python:3.12-alpine3.23` so `postgresql16` packages remain available after `python:3.12-alpine` moved to Alpine 3.25

## 0.25.0-ha1

- Addon: Persist auto-generated `SECRET_KEY` to `/data/secret_key` in `run.sh` when `secret_key` is unset in add-on options, preventing encrypted bank connection sessions (`session_id_enc`) and stored secrets from becoming undecryptable across add-on restarts and updates

## 0.25.0-ha

- Sync with upstream Securo v0.25.0 (from v0.24.0)
- Upstream: New Alembic migrations 149–156 (`agent_message_attachments`, `workspace_voice_input_settings`, `agent_conversation_last_read`, `agent_mcp_servers`, `agent_routines`, `agent_routine_tools`, `agent_memory`, `workspace_onboarding`)
- App: Re-applied Patch `0002` (transaction fingerprint stability without `account_uid`, configurable `enable_banking_history_days: 999`) and Patch `0003` (`enable_banking.py` session expiry diagnostics and `_needs_present_user` guard)
- App: Updated `nginx.conf` `/static/` location with `include /etc/nginx/mime.types;` and `types { text/javascript mjs; }` so PDF.js `.mjs` workers serve as `text/javascript`
- App: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.24.0-ha

- Sync with upstream Securo v0.24.0 (from v0.23.0)
- Upstream: Reimbursement & split-expense linking on transactions, workspace invitations, asset precision improvements, and managed-instance operator/assistant controls
- Upstream: New Alembic migrations 136–148 (`user_quotas`, `user_external_reference`, `workspace_status`, `account_module_limits`, `quota_excess_date`, `assistant_message_quota`, `account_suspension`, `user_closing_on`, `asset_value_amount_precision`, `asset_quantity_precision`, `agent_managed_assistant`, `workspace_invitations`, `reimbursement_allocations`)
- Addon: Re-applied Patch `0002` (transaction fingerprint stability without `account_uid`, configurable `enable_banking_history_days: 999`)
- Addon: Patch `0003` (`enable_banking.py`): Check `_needs_present_user` before treating HTTP `401` on data endpoints as `SessionExpiredError`, preventing background PSU-header refusals from permanently marking Enable Banking connections as `expired`, and add `WARNING`-level logging on `401`/`410` and terminal session statuses
- Addon: Added `trusted_proxy_hops` option (default `1` for bundled Nginx) and exported `TRUSTED_PROXY_HOPS` in `run.sh` so manual browser syncs preserve `Psu-Ip-Address`
- Addon: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility and upstream `pip>=26.0` dependency

## 0.23.0-ha1

- Addon: Patch `0003` (`enable_banking.py`): Check `_needs_present_user` before treating HTTP `401` on data endpoints as `SessionExpiredError`, preventing background PSU-header refusals from permanently marking Enable Banking connections as `expired`
- Addon: Patch `0003`: Add `WARNING`-level logging of Enable Banking `401`/`410` response bodies and terminal session statuses to diagnose bank-side revocations vs. authorization errors
- Addon: Add `trusted_proxy_hops` option (default `1` for bundled Nginx) and export `TRUSTED_PROXY_HOPS` in `run.sh` so manual browser syncs preserve `Psu-Ip-Address`

## 0.23.0-ha

- Sync with upstream Securo v0.23.0 (from v0.21.0)
- Upstream: Read statements and receipts with LLM — drop PDF statements or snap receipts to automatically parse rows into review or match transactions (runs via configured workspace LLM connection, including local Ollama)
- Upstream: Transaction review queue — mark transactions as new until reviewed, filter across dates
- Upstream: Paid / unpaid status toggle on transactions
- Upstream: Group debt payback settlements — incoming transactions can settle group expenses with custom member allocations
- Upstream: Payee creation directly from transaction dialog
- Upstream: Plugins can add dashboard widgets and correct previously imported rows
- Upstream: One-time historical transfer scan on Rules page to link paired transfers
- Upstream: Asset portfolio enhancements: reorder wallets, collapse sold holdings, and right-click actions
- Upstream: Reconnect duplicate-connection adoption merged upstream (PR #1224) matching on `stable_external_id`
- Upstream: New Alembic migrations 125–135 (budget currency from owner, import log OFX UTC dates, transaction read state, transaction paid status, transaction typed primary, plugin connection routines, document extractions, notifications, admin access log, asset value gross amount, asset transaction price precision)
- Addon: Rebased Patch 0002 for v0.23.0 (preserves transaction fingerprint stability across re-auth without `account_uid`, configurable history window with `enable_banking_history_days: 999`; duplicate adoption removed as merged in upstream PR #1224)
- Addon: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility and added new document reading dependencies (`pypdfium2`, `pillow`)

## 0.21.0.0

- Sync with upstream Securo v0.21.0
- Upstream: Managed backups & restore — create, schedule, preview, download, and restore backups with retention controls
- Upstream: Securo as an installable app (PWA) with service worker offline session support
- Upstream: Custom plugin reports with charts and tables
- Upstream: Separate cash and investment accounts in dashboard net worth view
- Upstream: Transaction reminder flags and list filtering
- Upstream: Copy previous month budgets and convert existing transactions into recurring bills
- Upstream: Rules matching provider bank categories directly
- Upstream: Credit card masked numbers linked directly to credit-card transactions
- Upstream: Accountant P&L export booked in workspace currency
- Upstream: Enable Banking initial sync full history fetch with `strategy="longest"` (issue #792)
- Upstream: Asset bulk market price refresh and improved ticker symbol search
- Upstream: New Alembic migrations 119–124 (asset transaction source price, transaction card masked number, account cards, recurring transaction workspace uniqueness, transaction flag, transaction amount in account currency)
- Addon: Rebased Patch 0002 for v0.21.0 (stable transaction fingerprints without session `account_uid`, automatic stale connection adoption on reauth, configurable history window with `enable_banking_history_days: 999`)
- Addon: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.20.0.0

- Sync with upstream Securo v0.20.0
- Upstream: Plugin-provider connections — integrations that declare `provides` get their own bank connection with `provider = "plugin:<id>"`; provider name columns widened to 128 chars
- Upstream: Asset transaction splits — the asset ledger can now record stock splits
- Upstream: Agent tools initialization tracking — agents with no tool rows are no longer granted every tool; existing agents are marked as not initialized
- Upstream: MCP tool name length extended to 128 characters to match the MCP specification
- Upstream: Account reserved balances — provider-held earmarked funds (e.g. Pluggy `reservedBalances`) displayed separately
- Upstream: S3-compatible attachment storage support via `aiobotocore` (opt-in with `STORAGE_PROVIDER=s3`)
- Upstream: New Alembic migrations 114–118 (plugin-provider connections, asset splits, agent tools initialized, tool name length, reserved balances)
- Addon: Rebased Patch 0002 for v0.20.0 (stable transaction fingerprints without session `account_uid`, automatic stale connection adoption on reauth, configurable 999-day history window with `strategy="longest"`)
- Addon: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.19.0.0

- Sync with upstream Securo v0.19.0
- Upstream: Plugins catalog support for installing categories, rules, and themes with preview before applying
- Upstream: Unified library for dashboard, reports, and themes (drag, resize, and configure widgets; 9 themes in light/dark)
- Upstream: Income & expense statements in Reports, month by month per category group
- Upstream: Spending progress and transactions display on Budgets page; inline monthly budget editing with historical suggestions
- Upstream: Ability to change reporting date on synced transactions
- Upstream: In-app configuration for bank and exchange-rate providers under Admin
- Upstream: Recurring expense detection and cash-flow forecast via API and MCP server
- Upstream: Workspace-scoped access tokens for headless scripts and integrations
- Upstream: Enable Banking sync backoff, unattended background sync allowances, and PSU presence headers
- Upstream: New Alembic migrations 106–113 (access tokens, rule pack provenance, data plugins, UI library, rekey pre-v0.16.3 fallback IDs, reporting date override, plugin connections, provider settings)
- Addon: Rebased and streamlined Patch 0002 for v0.19.0 (stable transaction fingerprints without session `account_uid`, automatic stale connection adoption on reauth, configurable 999-day history window with `strategy="longest"`)
- Addon: Regenerated backend `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.18.0.0

- Sync with upstream Securo v0.18.0
- Upstream: Split transactions across several categories by amount or percentage, with list badges and dashboard drill-down support
- Upstream: Split recurring bills and installment series across categories; occurrences start split and resize with total amount changes
- Upstream: Category splits persist through CSV export/import, backups, and MCP server
- Upstream: MCP server addition: read investment ledger with asset transactions and cost basis
- Upstream: Net worth calculation updates: count credit card or loan positive balances as held money
- Upstream: Deleting a group settlement removes the transactions it generated
- Upstream: Preserved fiscal documents when merging payees
- Upstream: Preserved invoicing records and clients when an author user is deleted (foreign keys set null)
- Upstream: Preserved catalog metadata and fiscal snapshots when editing draft invoices or agreements
- Upstream: Clamped yearly asset growth from Feb 29 to Feb 28 in non-leap years
- Upstream: Re-keyed Enable Banking booked rows whose entry_reference arrives late to avoid duplicates
- Upstream: Flagged Enable Banking connections when an institution rejects all accounts
- Upstream: Fixed MCP list_accounts reporting manual account opening balance instead of current balance
- Addon: Realigned Alembic migrations to 100% vanilla upstream code, eliminating future migration renumbering; startup in `run.sh` automatically reconciles legacy shifted revisions (098..103) and legacy `stable_id` columns
- Addon: Re-applied Patch 0002 for upstream v0.18.0 (fingerprints without session account_uid, duplicate connection adoption on OAuth reauth, 999-day configurable history window)
- Addon: Regenerated `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.17.0.0

- Sync with upstream Securo v0.17.0
- Adoption of standardized `<upstream_version>.<addon_revision>` versioning scheme
- Upstream: Contract tracking for financing and loans (mortgages, car financing, student loans) with amortization schedules (Price/SAC), payoff tracking, and payment breakdown
- Upstream: Split mortgage payments into principal and interest against linked secured property
- Upstream: Loan contract terms override on bank-connected accounts
- Upstream: Monthly budget rollover, surplus analysis, and multi-month forecasting
- Upstream: One-click suggestion of budget limits from recent spending history
- Upstream: Net cash-flow bars in Reports and comparative balance evolution chart on Dashboard
- Upstream: MCP server additions (transaction notes/tags, category groups, goal and budget updates, 2026-07-28 Streamable HTTP transport)
- Upstream: Database connection resilience with `pool_pre_ping` for failover recovery
- Upstream: Multiple fixes across group splits, projection ownership shares, credit settlements, and registration settings
- Addon: Re-sequenced upstream migrations (`099` through `102` renumbered to `100` through `103`) to maintain unbroken Alembic chain from HAOS migration 098/099
- Addon: Rebased Patch 0002 for upstream v0.17.0 (fingerprints without session account_uid, duplicate connection adoption on OAuth reauth, 999-day configurable history window)
- Addon: Regenerated `uv.lock` with `fastembed` excluded for Alpine musl compatibility

## 0.35.0

- Sync with upstream Securo v0.16.6
- Upstream: Loan accounts linked to real-estate assets with debt and equity tracking
- Upstream: System theme that automatically tracks operating system preference
- Upstream: Reports range overhaul — month presets, period navigation, and year picker
- Upstream: Built-in AI agent templates (savings advisor, monthly review, budget watch, recurring audit)
- Upstream: Context menu for bulk transaction actions
- Upstream: One-click "Mark as posted" for pending transactions from the row
- Upstream: Dashboard, accounts, rules, and categories refresh button
- Upstream: Shared credit line per-card open bill calculation
- Upstream: Transfer badge names linked account
- Upstream: Transfer-pair MCP tools in built-in MCP server
- Upstream: Configurable automatic bank sync interval (`BANK_SYNC_MIN_INTERVAL_HOURS`)
- Upstream: New currencies: Georgian lari (`GEL`) and South African rand (`ZAR`)
- Upstream: Multiple fixes across group balances, currency conversions, SimpleFIN sync resilience, and invoice matching
- Addon: Removed Ingress support in favor of direct standalone access (port 8080) for a 100% vanilla upstream frontend
- Addon: Re-sequenced upstream loan-property migration as Alembic revision 099 (`099_loan_property_link.py`) to prevent collision with local migration 098
- Addon: Rebased and standardized Patch 0002 for upstream v0.16.6
- Addon: Added `bank_sync_min_interval_hours` configuration option (default: 4 hours)

## 0.34.1

- Fix: Add Alembic migration 098 to rename legacy `accounts.stable_id` to `accounts.stable_external_id` for existing installations upgrading from add-on 0.32/0.33

## 0.34.0

- Sync with upstream Securo v0.16.5
- Upstream: Fix Enable Banking duplicate account creation on reauthorization via stable external ID matching (PR #1106, superseding early-adopted PR #1074)
- Upstream: Import improvements — report malformed QIF and CAMT records in preview, stop guessing on bad CSV amount, rate, fee and date cells
- Upstream: Transaction improvements — require explicit account in new transaction form, sync list across browser tabs on change, sort by converted amount
- Upstream: Account & reports improvements — server-computed account page balances, hold card limit for future-dated charges, validate custom date ranges against calendar, keep closed account history in period reports
- Upstream: Currency support — add Hong Kong dollar (HKD) and New Taiwan dollar (TWD)
- Upstream: Market prices & Pluggy — normalize GBp/ZAc prices in batch refresh, date future installments in billed month, avoid marking positions sold on stale withdrawal status
- Upstream: PWA support — web app manifest and icons for installed PWAs
- Addon: Rebase Patch 0002 for upstream v0.16.5 (re-keys legacy `stable_id` references to official `stable_external_id`)
- Addon: Add automatic DB migration in `run.sh` to rename legacy `stable_id` to `stable_external_id` for existing installations
- Addon: Fix stale `BUILD_VERSION` in Dockerfile

## 0.33.0

- Sync with upstream Securo v0.16.4
- New: Hungarian (`hu`) and Czech (`cs`) complete interface translations with plural forms
- New: Cash flow projection zero-date reporting — the report identifies the lowest point of projection and marks the date when the balance crosses zero
- New: Description suggestions in transaction form — autocomplete suggestions based on previously typed descriptions, pre-filling last used category and payee
- New: Search and URL query/status filters for Groups
- New: Select/Deselect all transactions checkbox in manual import across filtered rows
- New: Macedonian Denar (`MKD`) currency support
- New: Kazakhstani BIN and IIN fiscal pack validation
- Fix: Credit card detail page utilization correctly reported from real account balance
- Fix: Onboarding tour buttons kept inside card bounds on narrow viewports
- Fix: Asset transaction total priced in the holding's own currency
- Fix: Repeating an amount typed with comma-decimals as installments preserves cents
- Fix: Phantom duplicate cleanup avoids deleting legitimate same-day repeat transactions
- Fix: Stable transaction list pagination with id tie-breaking
- Fix: Passkey management dialog session isolation
- Fix: Recurring invoice date generation using workspace dates near midnight
- Fix: Imported transactions evaluated as posted before rule matching
- Fix: Asset groups strictly scoped to their workspace
- Fix: Rule preview accurately reflects hidden category availability
- Fix: Recurring transaction calendar date preserved in dialog
- Fix: Asset page empty states card alignment
- Patch 0002 rebased: Enable Banking stable fingerprints, duplicate-connection adoption on reconnect, and configurable history window (`strategy="longest"`) updated for upstream v0.16.4
- Chore: Update `uv` lockfile and backend dependencies

## 0.32.0

- Sync with upstream Securo v0.16.3 (includes v0.16.2 and v0.16.3)
- New: Recurring invoices — an agreement that emits one invoice per period, with dated price terms
- New: Invoice instalments ("3x", "half upfront / half on delivery") as rows that settle in order
- New: Invoice deductions — debt closed by withholding or a fee, without money arriving
- New: Invoice product and service catalog with per-item pricing
- New: Per-workspace timezone
- New: Rename a bank-synced transaction from the edit dialog, with the bank's text kept underneath and a Restore original link
- New: Kazakhstani tenge (`KZT`)
- Fix: Default categories and groups can be deleted, relocating entries still in use
- Fix: A refund now counts against its category's budget instead of being ignored
- Fix: OFX import tolerates a non-standard encoding header in the SGML preamble
- Fix: OFX import keeps every row when a bank reuses one FITID (key now includes amount and type)
- Fix: CSV import infers the thousands separator per column instead of treating a lone comma as a decimal point
- Fix: Enable Banking names a transaction after the counterparty when the bank sends no description, and keeps transactions carrying only a transaction date
- Fix: Enable Banking reauthorisation no longer duplicates accounts — matches on the bank's own `identification_hash` (`accounts.stable_id`, migration `097`), with a masked-identifier fallback for rows predating the column
- Fix: Enable Banking surfaces a bank-side `ASPSP_ERROR` as needing retry instead of reporting a successful empty sync
- Fix: Enable Banking requests the longest window the bank serves (`strategy="longest"`), configurable via `enable_banking_history_days` (default 999), still falling back to 30 days on `WRONG_TRANSACTIONS_PERIOD`
- Fix: Transaction fingerprints no longer include the session-scoped account UID, so a reconnect cannot re-import an account's whole history as new transactions
- Fix: A lapsed connection is adopted on reconnect instead of leaving a second row for the same bank (only when exactly one stale connection matches, never an active one)
- Fix: Legacy duplicate accounts created by add-on 0.31.1/0.31.2 are consolidated onto one account on the next sync
- Fix: Dashboard and sidebar agree on account balances and ordering
- Fix: Per-account institution hint for brokerage accounts grouped under a banking connection
- Fix: Shared credit line counted once in the net worth tooltip
- Fix: Editing a tracked holding no longer wipes its cost basis
- Fix: Import history totals shown in the statement currency, not the workspace currency
- Fix: "% of portfolio" populated for holdings in your own currency
- Fix: A user with reconciliation history can be deleted
- Fix: Agent chat with current Claude models (the unsupported `temperature` is no longer sent)
- Fix: CSV import handles any currency symbol, not just `R$`, and matches the type column case-insensitively
- Fix: Balance chart renamed to Balance Evolution to match what it plots
- Fix: Connection status badges and labels translated across all locales
- Database: Automatic migrations `092`–`097` for invoice schedules, catalog, instalments, workspace timezone, reconciliation FK delete actions, and `accounts.stable_id`
- Chore: Update `uv` lockfile and backend dependencies for upstream v0.16.3

## 0.31.2

- Sync with upstream Securo v0.16.1
- New: Custom date range picker for report analysis (Net Worth, Income & Expenses)
- New: Transfer matching rules tab directly on the Rules page
- New: Four new currencies: Serbian Dinar (`RSD`), Jamaican Dollar (`JMD`), Saudi Riyal (`SAR`), Qatari Riyal (`QAR`)
- New: Collapsible desktop sidebar for wider workspace views
- Fix: Harden bank connection sync correctness and duplicate prevention across providers
- Fix: Persist manual transaction external IDs across edits
- Fix: Return newest messages when agent conversation history window is exceeded
- Fix: Allow receipt attachments upload over plain HTTP
- Fix: Strip marker characters (`*`, `#`) from CSV template headers for auto-detection
- Fix: Deduplicate Pluggy shared credit balance calculations
- Fix: Shape `get_account_summary` MCP tool payload consistently with other tools
- Database: Automatic migrations `090` (account shared balance group) and `091` (suggestion transaction kind)
- Chore: Update Python and dependency lockfile (`uv` 0.12.17)

## 0.31.1

- Fix: Prevent duplicate bank accounts on Enable Banking reauthorization by matching existing accounts on masked number and currency when ephemeral session UIDs rotate
- Fix: Prevent duplicate bank connections by automatically adopting existing disconnected/expired connections matching the institution name on OAuth reconnect
- Fix: Stable transaction fingerprints across Enable Banking reauth sessions by excluding ephemeral session account UIDs from hash calculation
- Fix: Expand initial Enable Banking transaction sync history to 999 days using `strategy="longest"` (configurable via `enable_banking_history_days`)
- Fix: Automatic self-healing consolidation of legacy duplicate accounts and transactions under a connection, preserving the original account UUID and custom display names
- New: Add `enable_banking_history_days` configuration option in add-on options (default: 999)

## 0.31.0

- Sync with upstream Securo v0.16.0
- New: Automated payment matching to open invoices with customizable reconciliation threshold rules
- New: Reconciliation review queue with one-click match/decline, history tracking, and cash forecast integration
- New: Rule editor pre-fills conditions and actions directly when adding a transaction to a rule
- New: MCP rule management tools (list, preview, create, update, delete via agent proposals)
- New: Seven new currencies: Chinese Yuan (`CNY`), Malaysian Ringgit (`MYR`), Egyptian Pound (`EGP`), Thai Baht (`THB`), UAE Dirham (`AED`), Moldovan Leu (`MDL`), Pakistani Rupee (`PKR`)
- New: Indian financial year support (April–March fiscal cycle, INR currency formatting, day-first dates)
- Fix: Editing recurring schedule recalculates and moves the next occurrence date
- Fix: Synced credit card installments inherit category from the first installment
- Fix: Credit card bill total calculation preserves charges categorized as transfers
- Fix: Hand-picked date range expansions on cards no longer hide billed charges
- Fix: Payee list pagination, long name truncation, and case-insensitive collation under C-locale Postgres
- Fix: Preselect recognized categories during CSV import preview
- Fix: Thought signature preservation in Gemini/OpenAI-compatible streaming tool responses
- Fix: Removal dialogs for 2FA and passkeys on OIDC-only instances
- Database: Automatic migrations `086` to `089` for reconciliation rules, suggestions, and history
- Chore: Update `uv` to 0.12.15 and refresh dependencies

## 0.30.1

- Sync with upstream Securo v0.15.1
- New: Greek (`el`), Hindi (`hi`), and Japanese (`ja`) UI translations
- New: Passkey conditional UI login enhancement (autofill integration)
- New: Rules filter support
- New: Biweekly and semiannual recurrence frequencies
- New: Report exclusion flag for transactions
- New: External ID support for assets via API
- Fix: Show profit calculations for manual and sold holdings
- Fix: Clarify pending spending and keep projections inside total shown in transaction drill-down
- Fix: CSV import error handling and failed row tracking
- Fix: Rules overriding provider categories during sync
- Fix: Credit card bill totals excluded from reporting filter
- Fix: Client IP derivation from configured trusted-proxy hop
- Chore: Update Python and frontend dependencies (`uv`, `react-is`, `ty`)

## 0.30.0

- Sync with upstream securo v0.15.0
- New: Invoices module (receivables ledger, invoice lifecycle, line items, logo upload, attachments)
- New: Server-side invoice PDF generation via ReportLab
- New: Public shared invoice tokens (`/i/:token`)
- New: Slovak (`sk`) translations
- New: Azerbaijani Manat (`AZN`) and Turkish Lira (`TRY`) currency support
- New: Azerbaijani jurisdiction tax ID and amount formatting validation rules
- Fix: Enable Banking pagination loops and duplicate transaction import prevention
- Fix: Shared bank connection scoping and connection owner assignment
- Fix: Dashboard pending spend inclusion in category widget
- Update: Frontend upgraded to Vite 8 and TypeScript 7

## 0.29.2

- Add `Cache-Control: no-cache, no-store, must-revalidate` to `index.html` in Nginx to prevent browsers from caching stale bundle script hashes across updates

## 0.29.1

- Fix blank screen on OAuth callbacks and nested routes (`/oauth/callback`, `/auth/oidc/callback`, `/accounts/:id`) by mapping nested `/static/` asset requests in Nginx

## 0.29.0

- Sync with upstream securo v0.14.5
- New: OIDC-only local auth toggle (`local_auth_enabled`)
- New: Encrypted workspace backups with password (AES-256 via pyzipper)
- New: Rule preview before saving
- New: Dashboard calendar/list view for period transactions
- New: Investment order import from broker CSV
- New: Nested AND/OR rule condition groups
- New: Dutch (nl) translations
- New: Vietnamese Dong (VND) and Singapore Dollar (SGD) support
- New: Hidable default categories
- Fix: Reject unsafe regex rule patterns
- Fix: Confirm destructive deletions
- Fix: Pluggy savings subtypes mapping
- Fix: SimpleFIN institutions as first-class rows
- Update: React 19, Zod v4, Tailwind v4, Vite 7
- Update: Supply chain hardening for frontend dependencies

## 0.27.1

- Fix blank page on nested routes (e.g. `/agents/connections`) when static assets resolved as `/agents/static/...`

## 0.27.0

- Opt-in AI agents and built-in MCP server (`agents_enabled`)
- Expose MCP on port 8765 and proxy `/mcp` on the web port
- Persist MCP JWT secret under `/data` so minted tokens survive restarts
- Native (fastembed) embeddings remain unavailable on Alpine; use Ollama or OpenAI for RAG
- Document how to enable MCP, mint a token, and connect Claude/HA clients (mapped ports, not ingress)

## 0.26.10

- Fix OIDC login redirect to use basename for ingress compatibility
- Fix agents SSE fetch URL to use absolute path with basename
- Fix chatUrl helper to include basename prefix

## 0.26.9

- Fix axios baseURL to use absolute path with basename for reliable ingress API routing

## 0.26.8

- Fix account detail page crash when `account.type` is empty string

## 0.26.7

- Fix account detail page crash when projected transactions data is not an array

## 0.26.6

- Fix HA ingress path detection to match `/api/hassio_ingress/<token>` pattern
- Fix account detail page crash when `account.type` is undefined

## 0.26.4

- Fix 401 redirect loop under ingress (was redirecting to `/login` without prefix)
- Fix hardcoded absolute paths in OIDC callback, login handler, agents link, and SSE client
- Extract shared basename utility for consistent ingress path detection

## 0.26.3

- Detect Home Assistant ingress base path dynamically for React Router
- Fix hardcoded absolute API path in agents stream
- Fix favicon paths in index.html

## 0.26.1

- Enable image-based auto-updates via GHCR

## 0.26.0

- Initial HA addon release
- All-in-one: PostgreSQL, Redis, backend, frontend, Celery
- Ingress support
- Bank sync via Pluggy, Enable Banking, SimpleFIN
- OIDC support
