<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./readme-banner-dark.png">
    <img alt="OpenChannels" src="./readme-banner.png">
  </picture>
</p>

# OpenChannels

**Every conversation your AI employee handles — WhatsApp, Telegram, Slack, email — in one inbox.**

[![Deploy to Clawnify](https://app.clawnify.com/deploy-button.svg)](https://app.clawnify.com/deploy?repo=clawnify/OpenChannels)

Part of the [Clawnify v1 library](https://www.clawnify.com/v1/shared-inbox?utm_source=github&utm_medium=readme&utm_campaign=OpenChannels): working internal apps you add to your workspace and adapt to your business.

An open-source shared inbox built for teams whose first responder is an AI agent. Where classic shared inboxes exist so *humans* can answer everything, OpenChannels exists so a human can *review* everything: the agent triages, drafts, replies and logs what it did; you read one timeline per contact and jump in only when it matters.

## How it works

```
WhatsApp / Telegram / Slack / Email
        │  (channels the agent already sits on)
        ▼
  Clawnify agent ──ingest──▶  OpenChannels (this app)
        ▲                     conversations · messages · audit trail
        └────outbox◀──────    replies you compose in the UI
```

- **Ingest** — the agent mirrors every inbound/outbound channel message into the app (`POST /api/ingest`, idempotent per channel message id). History backfill uses the same call.
- **Audit trail** — every action the agent takes on a conversation ("Booked the appointment", "Escalated to Sara") lands as a system line inside the thread.
- **Replies are agent-mediated** — hitting *Send* queues the message; the agent picks it up from `GET /api/outbox`, sends it through the channel's own tools, and confirms delivery. The app has **no channel credentials and no send path of its own**, so your channel allowlists and approval rules keep applying.
- **Internal notes** — comment inside a thread without ever messaging the contact.

## Features

- Three-pane inbox: channel navigation (live counts) → conversation list (search, unread) → thread
- Needs reply, Unread and Replied views. A thread stays in Needs reply from the contact's message until someone writes back: reading it doesn't clear it, a template doesn't, and an emoji reaction doesn't put it there
- Every view is a URL (`/ch/whatsapp`, `/closed`, `/c/<id>`), so back, reload and cmd-click all behave
- One conversation per contact, closed threads reopen automatically on new inbound
- Queued / sent / failed delivery states on every outgoing reply
- Start a conversation by searching the people app you already have — point the
  inbox at it once and pick a person instead of typing a phone number. Contacts
  link to that record rather than copying it, so your CRM stays the one place a
  person's details live
- WhatsApp marketing templates go out through Meta's Marketing Messages API, everything else through the Cloud API. Accept the Marketing Messages API terms on your WhatsApp Business account; until you do, marketing templates fall back to the Cloud API, which stops carrying them on 13 October 2027
- SMS through your own Twilio account: connect Twilio (Account SID and Auth Token), or reuse the `TWILIO_ACCOUNT_SID` and `TWILIO_AUTH_TOKEN` environment variables if you already set them for OpenDialer, then point a number at the inbox with `POST /api/sms/numbers/:id/connect`. Replies go out from the number in the recipient's country when you have one, incoming texts and delivery receipts arrive directly, and every webhook is checked against Twilio's signature. US numbers need toll-free verification or A2P 10DLC registration on Twilio before carriers deliver them
- Multi-tenant by construction (org-scoped rows, platform-injected identity)
- Dark mode, agent mode (`?agent`), keyboard-friendly composer

## Deploy

Runs on the [Clawnify](https://clawnify.com) platform — the agent, channels, database and hosting come with it:

```bash
pnpm install
pnpm deploy        # → https://<slug>.apps.clawnify.com
```

Then tell your agent to read `agent.md` and start mirroring its channels.

## Local development

```bash
pnpm install
pnpm dev           # UI on :5173, API on :8787 (local SQLite)
```

The Vite proxy injects a local dev identity; seed data by curling `POST /api/ingest` with the same headers (see `agent.md` for the payload shape).

## Stack

Hono API + React + Vite over a SQLite database (Drizzle) — the standard Clawnify app template. API surface is OpenAPI-typed and self-documented at `/llms.txt` and `/api/openapi.json`.

<!-- clawnify:access:start -->
## Sign-in and access

On [Clawnify](https://clawnify.com), sign-in, access and roles are run by the platform, not written into this app: they are the code where one mistake exposes your data.

- **One sign-in for every app.** Your team signs in to Clawnify once. This app has no login page, password reset or user table of its own.
- **Private by default.** Only your workspace's members and agents can open it. Every other request is refused before it reaches the app's code. Owners can require two-factor sign-in.
- **People and roles.** Each request carries the verified person (`user(c)` from `@clawnify/app`), and `members(env)` (0.4.20 and later) lists the workspace with names, photos and roles. `hasRole(c, "admin")` keeps an action to admins on Team plans and above.
- **Public only where declared.** As shipped, `clawnify.json` opens these paths to anyone under `api.public_routes`: `/api/media/**`, `/api/sms/inbound` (POST), `/api/sms/status` (POST). Everything else stays private.

Running this app outside Clawnify? There is no sign-in in the code, so put your own in front of it. [How access works](https://docs.clawnify.com/concepts/apps/#who-can-open-your-app)
<!-- clawnify:access:end -->

## License

MIT

### Connect a CRM

Set the optional `CRM_APP_ID` to an OpenCRM app in the same Clawnify workspace.
The new-conversation picker can then find its contacts and retain the link to
the selected record. A profile source saved through `/api/profile-source` takes
precedence, so an existing custom people directory keeps its mapping.
