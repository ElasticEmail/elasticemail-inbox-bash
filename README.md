<!-- BEGIN GENERATED:logo -->
<div align="center">

<img src=".github/inbox-logo.png" alt="Elastic Email Inbox" width="96" />
<!-- END GENERATED:logo -->

# Elastic Email Inbox Bash SDK

<!-- BEGIN GENERATED:header -->
Work with [Elastic Email Inbox](https://elasticemail.com/inbox) from the command line and shell scripts. Read and answer customer conversations, assign them to teammates, and get notified when new messages arrive.

[![Bash](https://img.shields.io/badge/Bash-4.3%2B-4EAA25?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![cURL](https://img.shields.io/badge/requires-cURL-073551?logo=curl&logoColor=white)](https://curl.se)
[![API](https://img.shields.io/badge/API-v1-0A7BBB)](https://api.inbox.elasticemail.com/v1/openapi.json)
[![OpenAPI](https://img.shields.io/badge/OpenAPI-3.1-6BA539?logo=openapiinitiative&logoColor=white)](https://api.inbox.elasticemail.com/v1/openapi.json)
[![OpenAPI Generator](https://img.shields.io/badge/generated%20by-OpenAPI%20Generator-6BA539?logo=openapiinitiative&logoColor=white)](https://openapi-generator.tech)
[![MCP](https://img.shields.io/badge/MCP-compatible-5A45FF)](https://github.com/ElasticEmail/elasticemail-inbox-mcp)
[![License: MIT](https://img.shields.io/github/license/ElasticEmail/elasticemail-inbox-bash?color=yellow)](LICENSE)

[![Latest release](https://img.shields.io/github/v/release/ElasticEmail/elasticemail-inbox-bash?logo=github&label=release)](https://github.com/ElasticEmail/elasticemail-inbox-bash/releases)
[![Last commit](https://img.shields.io/github/last-commit/ElasticEmail/elasticemail-inbox-bash?logo=github)](https://github.com/ElasticEmail/elasticemail-inbox-bash/commits/master)
[![Open issues](https://img.shields.io/github/issues/ElasticEmail/elasticemail-inbox-bash?logo=github)](https://github.com/ElasticEmail/elasticemail-inbox-bash/issues)
[![GitHub stars](https://img.shields.io/github/stars/ElasticEmail/elasticemail-inbox-bash?style=flat&logo=github)](https://github.com/ElasticEmail/elasticemail-inbox-bash/stargazers)

[What it does](#what-it-does) •
[Installation](#installation) •
[Quick start](#quick-start) •
[Examples](#more-examples) •
[Webhooks](#webhooks) •
[API reference](#api-reference) •
[Models](#models) •
[Contributing](#contributing)

</div>

---
<!-- END GENERATED:header -->

<p align="center">
  <img src=".github/quickstart.gif" alt="Listing open conversations and sending an email with the Elastic Email Inbox Bash SDK" width="820" />
</p>

## What it does

Elastic Email Inbox is a shared inbox for teams. Email sent to addresses like support@ or sales@ arrives in one place together with live chat and SMS, and the team assigns each conversation, replies to it and leaves notes for each other.

This library lets your own software do that work without anyone opening the Inbox app. It could send a first reply when a customer writes in at night, open a ticket in your own system for every new message, close conversations nobody has touched in a month, or keep a screen in the office showing how many customers are waiting.

You'll need an API key, which an Inbox admin creates in settings, and someone comfortable writing Bash. If you'd rather have an AI assistant such as Claude do this work, see [Use with AI agents](#use-with-ai-agents). That route needs no programming.

## What you can do

You can list conversations, open one with all of its messages and attachments, assign it to a teammate, snooze it until later or close it. One request can change up to 100 conversations at once.

You can send a new email, reply inside a conversation, forward a message, or add an internal note that only your team sees. Messages can carry tags.

Search looks through the subject and text of every message. You can narrow the results by inbox, status, assignee, tag or date.

Inbox can tell your software when something happens, such as a new message, a send that failed, or a conversation assigned to someone. It posts these to a web address you choose (a webhook). Software that can't receive calls from the internet can fetch the list of recent events instead. If your server was down, Inbox can send the missed webhooks again, and your program can save a bookmark in the event list so it picks up where it stopped.

Setup is covered too: creating inboxes, connecting your own email domain, and checking that the domain's DNS records are right.

### For Bash developers

It is one script on top of cURL. Every operation is a subcommand with its own `--help`, options before the operation go straight to cURL, and `--dry-run` prints the cURL command instead of running it. Completion files for Bash (`ElasticEmailInbox.bash-completion`) and Zsh (`_ElasticEmailInbox`) are included.

Sending commands take an `Idempotency-Key:` header argument: if a send times out and you retry with the same key, the email still goes out only once. `inbox_verify_webhook` in `webhooks.sh` checks that a webhook really came from Inbox.

## How it works

<p align="center">
  <img src=".github/how-it-works.svg" alt="Your app calls the REST API through this SDK, AI agents call the same operations over MCP, and Inbox sends signed events to your webhook endpoint" width="900" />
</p>

Your program talks to Inbox through this library, using an API key. AI assistants such as Claude can do the same things through the Inbox MCP server, also with an API key. When something happens in an inbox, Inbox can send the news straight to your server as a webhook, or your program can collect it from the event list when it's ready. Each webhook is signed, so your server can check it really came from Inbox.

## Requirements

| Tool | Version |
| --- | --- |
| Bash | 4.3 or later |
| cURL | Any recent version |
| `column` | From `util-linux` or `bsdmainutils` (preinstalled on macOS and most Linux distributions) |
| OS | Linux, macOS (with a newer Bash, see below), WSL, or the bundled Docker image |

You'll also need an Elastic Email Inbox **API key** (`cdk_live_…`). An organization admin creates one in [Settings → API keys](https://inbox.elasticemail.com/dashboard/settings/apikeys) and picks its scopes there. The key is shown once.

macOS ships Bash 3.2, which the client refuses to run on. Install a current Bash with `brew install bash`; the script starts with `#!/usr/bin/env bash`, so it uses the first `bash` in your `PATH`. The examples and the snippets below read JSON with [jq](https://jqlang.org).

## Installation

The client is one script, `ElasticEmailInbox`, attached to every [GitHub release](https://github.com/ElasticEmail/elasticemail-inbox-bash/releases):

<!-- BEGIN GENERATED:install -->
```bash
curl -fsSLO https://github.com/ElasticEmail/elasticemail-inbox-bash/releases/download/1.0.0/ElasticEmailInbox
chmod u+x ElasticEmailInbox
./ElasticEmailInbox --version
```
<!-- END GENERATED:install -->

`--version` prints the API version the script was generated from. Put the script anywhere in your `PATH` to call it without `./`.

The webhook verifier is a separate file, [`webhooks.sh`](webhooks.sh), that you source into your own scripts:

```bash
curl -fsSLO https://raw.githubusercontent.com/ElasticEmail/elasticemail-inbox-bash/master/webhooks.sh
```

## Quick start

### Configure the client

```bash
host=https://api.inbox.elasticemail.com
auth="Authorization:Bearer $INBOX_API_KEY"
```

The client has no default host, so every call passes `--host`. After the operation name, `name=value` sets a path or query parameter, `Name:value` adds a header (the key goes in this way), and `-` sends the body from stdin. The response body is printed as it arrives.

> [!TIP]
> Keep the key out of source code. Load it from an environment variable, an uncommitted `.env` file or a secrets manager.

### List your inboxes

```bash
./ElasticEmailInbox --host "$host" listInboxes limit=20 "$auth" |
    jq -r '.data[] | "\(.id) \(.email_address)"'
```

### Send an email

```bash
jq -n '{to: ["jane@example.com"], subject: "Your order has shipped", text: "Hi Jane, order A-1042 is on its way."}' |
    ./ElasticEmailInbox --host "$host" sendEmail inbox_id="$INBOX_ID" "Idempotency-Key:$(uuidgen)" "$auth" - |
    jq -r '.data | "\(.id) \(.conversation_id)"'
```

The inbox sends from its own address. A custom domain has to be [verified](https://inbox.elasticemail.com/dashboard/settings/domains) before its inboxes can send.

### Reply to the latest open conversation

```bash
conversation_id=$(./ElasticEmailInbox --host "$host" listConversations status=open limit=1 "$auth" | jq -r '.data[0].id // empty')
if [[ -n $conversation_id ]]; then
    message_id=$(./ElasticEmailInbox --host "$host" listConversationMessages conversation_id="$conversation_id" limit=100 "$auth" |
        jq -r '.data[-1].id')
    jq -n '{text: "Thanks, we are on it."}' |
        ./ElasticEmailInbox --host "$host" replyToMessage message_id="$message_id" "$auth" -
fi
```

### Timeouts, retries and a proxy

These are cURL options, so they go before the operation name:

```bash
./ElasticEmailInbox --connect-timeout 5 --max-time 30 --retry 3 --proxy http://proxy.example.com:8080 \
    --host "$host" listInboxes "$auth"
```

`--retry` repeats a call after a timeout and after `408`, `429`, `500`, `502`, `503` and `504`, and cURL 7.66 or later waits for `Retry-After`. Give every send an `Idempotency-Key` before you turn it on, so a repeated send isn't delivered twice.

## More examples

Twelve runnable examples are in [`examples/`](examples/README.md). Each one is a single file that reads its inputs from environment variables, and each has a walkthrough next to it.

Script | Walkthrough
--- | ---
[addDomain](examples/functions/addDomain.sh) | [readme](examples/functions/addDomain.md)
[bulkUpdateConversations](examples/functions/bulkUpdateConversations.sh) | [readme](examples/functions/bulkUpdateConversations.md)
[createWebhook](examples/functions/createWebhook.sh) | [readme](examples/functions/createWebhook.md)
[followEvents](examples/functions/followEvents.sh) | [readme](examples/functions/followEvents.md)
[handleErrors](examples/functions/handleErrors.sh) | [readme](examples/functions/handleErrors.md)
[listInboxes](examples/functions/listInboxes.sh) | [readme](examples/functions/listInboxes.md)
[listOpenConversations](examples/functions/listOpenConversations.sh) | [readme](examples/functions/listOpenConversations.md)
[readConversation](examples/functions/readConversation.sh) | [readme](examples/functions/readConversation.md)
[replyAndAddNote](examples/functions/replyAndAddNote.sh) | [readme](examples/functions/replyAndAddNote.md)
[searchMessages](examples/functions/searchMessages.sh) | [readme](examples/functions/searchMessages.md)
[sendEmail](examples/functions/sendEmail.sh) | [readme](examples/functions/sendEmail.md)
[verifyWebhook](examples/functions/verifyWebhook.sh) | [readme](examples/functions/verifyWebhook.md)

## Authentication

Every request sends the key as a bearer token: `Authorization: Bearer cdk_live_…`. The key belongs to the organization, and its scopes decide what it can call. A call outside them fails with `403 scope_missing`, and the problem body names the scope you need. Scopes can't be added to an existing key, so create a new one.

| Scope | Lets the key |
| --- | --- |
| `inboxes:read`, `inboxes:write` | list and read inboxes; create, rename and delete them |
| `conversations:read`, `conversations:write` | list and read conversations and their messages; assign, tag and change status |
| `messages:read` | read single messages, attachments and full-text search |
| `messages:send` | send new emails and forwards |
| `messages:write` | reply in a thread, add internal notes, set message tags |
| `webhooks:read`, `webhooks:write` | list webhook endpoints and deliveries; create, change, test and delete them |
| `events:subscribe` | read the event feed and keep checkpoints |
| `domains:read`, `domains:write` | list custom domains and their DNS records; add, verify and delete them |

A key can also be limited to some inboxes. Then it only sees conversations and messages in those inboxes, and an id from any other inbox answers `404`, the same as an id that doesn't exist.

## Errors and retries

Errors are [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) `application/problem+json` bodies. Branch on `code`, which is stable, not on `title` or `detail`. `remedies` says what to do next in plain words, and `request_id` is what support asks for.

```json
{
  "type": "urn:inbox:problem:scope_missing",
  "title": "API key lacks the required scope",
  "status": 403,
  "code": "scope_missing",
  "required_scope": "inboxes:read",
  "remedies": [
    {
      "summary": "Generate a new API key with the inboxes:read scope in Settings → API keys. Scopes cannot be added to an existing key.",
      "required_scope": "inboxes:read"
    }
  ],
  "request_id": "req_7f9c2b6e-3a1d-4c55-9d0e-2f6b1a8c4e11"
}
```

- `429 rate_limited` and `503` carry a `Retry-After` header in seconds. Wait that long, then retry.
- Sends, replies, forwards, notes and every other `POST` that creates something accept an `Idempotency-Key` header (1 to 128 of `A-Z a-z 0-9 _ -`). Retry with the same key and the same body within 24 hours and you get the first response back with `Idempotent-Replay: true`, and nothing is sent twice. The same key with a different body is `409 idempotency_key_reused`.
- A `409 idempotency_outcome_unknown` means the first attempt may have written something. Don't retry it blindly: look up the conversation first.

The client prints the response body whatever the status, problem JSON included. Its exit status is cURL's, so it reports a failed connection but not an HTTP error, and a call that pipes a body in with `-` always exits `0`. Check the body instead: a successful response has `data`, a problem has `code`. For the status and headers, have cURL write them to a file with `-D`:

```bash
headers=$(mktemp)
body=$(./ElasticEmailInbox -sS -D "$headers" --host "$host" listInboxes "$auth")
status=$(awk 'NR == 1 { print $2 }' "$headers")

if [[ $status == 429 ]]; then
    sleep "$(tr -d '\r' <"$headers" | awk -F': *' 'tolower($1) == "retry-after" { print $2 }')"
elif [[ $status != 2* ]]; then
    jq -r '"\(.code) \(.request_id)"' <<<"$body"
fi
```

## Pagination

List calls take `limit` (up to 100) and `cursor`, and answer `{ data, next_cursor, has_more }`. Pass `next_cursor` back as `cursor` until `has_more` is `false`. Cursors are opaque: don't build or edit them.

```bash
cursor=
while :; do
    page=$(./ElasticEmailInbox --host "$host" listConversations status=open limit=100 cursor="$cursor" "$auth")
    jq -r '.data[] | "\(.id) \(.subject)"' <<<"$page"
    [[ $(jq -r .has_more <<<"$page") == true ]] || break
    cursor=$(jq -r .next_cursor <<<"$page")
done
```

An empty `cursor=` is left out of the request, so the first call starts at the beginning. The event feed is the exception: pass `next_cursor` back as `after=`, not `cursor=`.

## Webhooks

Webhook endpoints receive events as signed JSON `POST` requests: `message.received`, `message.sent`, `message.failed`, `message.opened`, `message.spam`, `conversation.status_changed`, `conversation.assigned` and `domain.verified`. The endpoint must be `https` and answer `2xx` within 10 seconds. Failed deliveries are retried 7 more times over about 24 hours.

Each request has Standard Webhooks headers: `webhook-id`, `webhook-timestamp` and `webhook-signature`. The signature is `base64(HMAC-SHA256(key, "{webhook-id}.{webhook-timestamp}.{raw body}"))`, where the key is the base64-decoded secret without its `whsec_` prefix. Check it against the raw body before you parse it, reject timestamps more than 5 minutes off, and use `webhook-id` to drop duplicates. During a secret rotation the header holds two signatures separated by a space, and either one is valid.

The secret is returned once, when you create the endpoint or rotate its secret.

[`webhooks.sh`](webhooks.sh) defines `inbox_verify_webhook`. It needs Bash 4.3 or later, OpenSSL, `base64` and `od`. Source it, then give it the secret, a file with the request headers (one `Name: value` per line, names in any case) and a file with the raw body. It returns `0` for a valid signature and `1` otherwise:

```bash
. ./webhooks.sh

# headers.txt and body.bin as your HTTP server saved them
if inbox_verify_webhook "$INBOX_WEBHOOK_SECRET" headers.txt body.bin; then
    event_id=$(jq -r .id body.bin)
    # dedupe on event_id, then handle the event: jq -r .type body.bin
else
    echo "bad signature" >&2
fi
```

Bash can't listen on a port by itself. [`verifyWebhook.sh`](examples/functions/verifyWebhook.md) uses socat to run itself once per request, saves the headers and body to temporary files and answers `401` or `204`.

## Use with AI agents

The same API key works with the Inbox MCP server at `https://api.inbox.elasticemail.com/mcp`. Every operation in this SDK is also an MCP tool with the same arguments and scopes. For agent frameworks that speak [UTCP](https://utcp.io), the manual is at `https://api.inbox.elasticemail.com/v1/utcp`. Setup for Claude, Cursor and other clients is in [elasticemail-inbox-mcp](https://github.com/ElasticEmail/elasticemail-inbox-mcp).

Things to ask an agent once it's connected:

- "Which open conversations in Support have waited more than a day? Group them by topic."
- "Draft a reply to the latest message from jane@example.com saying the refund is done. Add it as a note, don't send it."
- "Find every conversation that mentions order A-1042 and assign them to Maya."
- "Which of my webhook endpoints failed in the last 24 hours, and what did they answer?"

## API limits

<!-- BEGIN GENERATED:api-limits -->
| What | Limit |
| --- | --- |
| Requests | 120 a minute per key, 600 a minute per organization |
| Requests running at once | 8 per key |
| Sends (new email, reply, forward) | 30 a minute per key; 500 an hour and 5,000 a day per organization |
| Search | 30 a minute per key |
| Creating inboxes, domains | 10 an hour per organization |
| Creating webhook endpoints | 20 an hour per organization, 20 endpoints in total |
| Request body | 1 MB; 14 MB on send routes |
| Attachments | 15 per message, 9.5 MB in total |
| Recipients | 50 per message |
| Request time | 30 seconds, then `503` |

Every response carries `RateLimit-Limit`, `RateLimit-Remaining` and `RateLimit-Reset` for the tightest bucket it used. The OpenAPI document lists each operation's buckets under `x-rate-limit`.
<!-- END GENERATED:api-limits -->

## API reference

<!-- BEGIN GENERATED:api-reference -->
All URIs are relative to `https://api.inbox.elasticemail.com/v1`. The client covers **38 operations** across 8 API groups: `ConversationsApi`, `DomainsApi`, `EventsApi`, `InboxesApi`, `MessagesApi`, `SearchApi`, `TagsApi` and `WebhooksApi`. Run `./ElasticEmail <operation> -h` for the parameters of any operation.

<details>
<summary><strong>Show all endpoints</strong></summary>


Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*ConversationsApi* | [**batchUpdateConversations**](docs/ConversationsApi.md#batchupdateconversations) | **POST** /conversations/batch | Update many conversations
*ConversationsApi* | [**getConversation**](docs/ConversationsApi.md#getconversation) | **GET** /conversations/{conversation_id} | Get a conversation
*ConversationsApi* | [**listConversations**](docs/ConversationsApi.md#listconversations) | **GET** /conversations | List conversations
*ConversationsApi* | [**updateConversation**](docs/ConversationsApi.md#updateconversation) | **PATCH** /conversations/{conversation_id} | Update a conversation
*DomainsApi* | [**createDomain**](docs/DomainsApi.md#createdomain) | **POST** /domains | Add a domain
*DomainsApi* | [**deleteDomain**](docs/DomainsApi.md#deletedomain) | **DELETE** /domains/{domain} | Delete a domain
*DomainsApi* | [**getDomain**](docs/DomainsApi.md#getdomain) | **GET** /domains/{domain} | Get a domain
*DomainsApi* | [**getDomainConnect**](docs/DomainsApi.md#getdomainconnect) | **GET** /domains/{domain}/domain-connect | Get a Domain Connect link for a domain
*DomainsApi* | [**getDomainZoneFile**](docs/DomainsApi.md#getdomainzonefile) | **GET** /domains/{domain}/zone-file | Get the zone file of a domain
*DomainsApi* | [**listDomains**](docs/DomainsApi.md#listdomains) | **GET** /domains | List domains
*DomainsApi* | [**verifyDomain**](docs/DomainsApi.md#verifydomain) | **POST** /domains/{domain}/verify | Verify a domain
*EventsApi* | [**getEventCheckpoint**](docs/EventsApi.md#geteventcheckpoint) | **GET** /events/checkpoints/{consumer} | Get an event checkpoint
*EventsApi* | [**listEvents**](docs/EventsApi.md#listevents) | **GET** /events | List events
*EventsApi* | [**putEventCheckpoint**](docs/EventsApi.md#puteventcheckpoint) | **PUT** /events/checkpoints/{consumer} | Save an event checkpoint
*InboxesApi* | [**createInbox**](docs/InboxesApi.md#createinbox) | **POST** /inboxes | Create an inbox
*InboxesApi* | [**deleteInbox**](docs/InboxesApi.md#deleteinbox) | **DELETE** /inboxes/{inbox_id} | Delete an inbox
*InboxesApi* | [**getInbox**](docs/InboxesApi.md#getinbox) | **GET** /inboxes/{inbox_id} | Get an inbox
*InboxesApi* | [**listInboxes**](docs/InboxesApi.md#listinboxes) | **GET** /inboxes | List inboxes
*InboxesApi* | [**updateInbox**](docs/InboxesApi.md#updateinbox) | **PATCH** /inboxes/{inbox_id} | Update an inbox
*MessagesApi* | [**addNote**](docs/MessagesApi.md#addnote) | **POST** /conversations/{conversation_id}/notes | Add an internal note
*MessagesApi* | [**forwardMessage**](docs/MessagesApi.md#forwardmessage) | **POST** /messages/{message_id}/forward | Forward a message
*MessagesApi* | [**getMessage**](docs/MessagesApi.md#getmessage) | **GET** /messages/{message_id} | Get a message
*MessagesApi* | [**getMessageAttachment**](docs/MessagesApi.md#getmessageattachment) | **GET** /messages/{message_id}/attachments/{attachment_id} | Get a download URL for an attachment
*MessagesApi* | [**listConversationMessages**](docs/MessagesApi.md#listconversationmessages) | **GET** /conversations/{conversation_id}/messages | List the messages of a conversation
*MessagesApi* | [**replyToMessage**](docs/MessagesApi.md#replytomessage) | **POST** /messages/{message_id}/reply | Reply to a message
*MessagesApi* | [**sendEmail**](docs/MessagesApi.md#sendemail) | **POST** /inboxes/{inbox_id}/messages | Send a new e-mail
*MessagesApi* | [**setMessageTags**](docs/MessagesApi.md#setmessagetags) | **PUT** /messages/{message_id}/tags | Set the tags of a message
*SearchApi* | [**searchMessages**](docs/SearchApi.md#searchmessages) | **POST** /search | Search messages
*TagsApi* | [**listTags**](docs/TagsApi.md#listtags) | **GET** /tags | List tags
*WebhooksApi* | [**createWebhook**](docs/WebhooksApi.md#createwebhook) | **POST** /webhooks | Create a webhook endpoint
*WebhooksApi* | [**deleteWebhook**](docs/WebhooksApi.md#deletewebhook) | **DELETE** /webhooks/{webhook_id} | Delete a webhook endpoint
*WebhooksApi* | [**getWebhook**](docs/WebhooksApi.md#getwebhook) | **GET** /webhooks/{webhook_id} | Get a webhook endpoint
*WebhooksApi* | [**listWebhookDeliveries**](docs/WebhooksApi.md#listwebhookdeliveries) | **GET** /webhooks/{webhook_id}/deliveries | List deliveries of a webhook
*WebhooksApi* | [**listWebhooks**](docs/WebhooksApi.md#listwebhooks) | **GET** /webhooks | List webhook endpoints
*WebhooksApi* | [**redeliverWebhookDelivery**](docs/WebhooksApi.md#redeliverwebhookdelivery) | **POST** /webhooks/{webhook_id}/deliveries/{delivery_id}/redeliver | Redeliver an event
*WebhooksApi* | [**rotateWebhookSecret**](docs/WebhooksApi.md#rotatewebhooksecret) | **POST** /webhooks/{webhook_id}/rotate-secret | Rotate the signing secret
*WebhooksApi* | [**testWebhook**](docs/WebhooksApi.md#testwebhook) | **POST** /webhooks/{webhook_id}/test | Send a test ping
*WebhooksApi* | [**updateWebhook**](docs/WebhooksApi.md#updatewebhook) | **PATCH** /webhooks/{webhook_id} | Update a webhook endpoint

</details>
<!-- END GENERATED:api-reference -->

## Models

<!-- BEGIN GENERATED:models -->
<details>
<summary><strong>Show all 90 models</strong></summary>

 - [AddNoteRequest](docs/AddNoteRequest.md)
 - [AddNoteResponse](docs/AddNoteResponse.md)
 - [AttachmentDownload](docs/AttachmentDownload.md)
 - [AttachmentInput](docs/AttachmentInput.md)
 - [AttachmentMeta](docs/AttachmentMeta.md)
 - [BatchUpdateConversationsRequest](docs/BatchUpdateConversationsRequest.md)
 - [BatchUpdateConversationsResponse](docs/BatchUpdateConversationsResponse.md)
 - [Conversation](docs/Conversation.md)
 - [ConversationAssignedEvent](docs/ConversationAssignedEvent.md)
 - [ConversationAssignedEventData](docs/ConversationAssignedEventData.md)
 - [ConversationBatchResult](docs/ConversationBatchResult.md)
 - [ConversationStatusChangedEvent](docs/ConversationStatusChangedEvent.md)
 - [ConversationStatusChangedEventData](docs/ConversationStatusChangedEventData.md)
 - [CreateDomainRequest](docs/CreateDomainRequest.md)
 - [CreateDomainResponse](docs/CreateDomainResponse.md)
 - [CreateInboxRequest](docs/CreateInboxRequest.md)
 - [CreateInboxResponse](docs/CreateInboxResponse.md)
 - [CreateWebhookRequest](docs/CreateWebhookRequest.md)
 - [CreateWebhookResponse](docs/CreateWebhookResponse.md)
 - [DeleteDomainResponse](docs/DeleteDomainResponse.md)
 - [DeleteInboxResponse](docs/DeleteInboxResponse.md)
 - [DeleteWebhookResponse](docs/DeleteWebhookResponse.md)
 - [Domain](docs/Domain.md)
 - [DomainConnect](docs/DomainConnect.md)
 - [DomainDnsRecord](docs/DomainDnsRecord.md)
 - [DomainVerifiedEvent](docs/DomainVerifiedEvent.md)
 - [DomainVerifiedEventData](docs/DomainVerifiedEventData.md)
 - [Event](docs/Event.md)
 - [EventCheckpoint](docs/EventCheckpoint.md)
 - [FieldError](docs/FieldError.md)
 - [ForwardMessageRequest](docs/ForwardMessageRequest.md)
 - [ForwardMessageResponse](docs/ForwardMessageResponse.md)
 - [GetConversationResponse](docs/GetConversationResponse.md)
 - [GetDomainConnectResponse](docs/GetDomainConnectResponse.md)
 - [GetDomainResponse](docs/GetDomainResponse.md)
 - [GetEventCheckpointResponse](docs/GetEventCheckpointResponse.md)
 - [GetInboxResponse](docs/GetInboxResponse.md)
 - [GetMessageAttachmentResponse](docs/GetMessageAttachmentResponse.md)
 - [GetMessageResponse](docs/GetMessageResponse.md)
 - [GetWebhookResponse](docs/GetWebhookResponse.md)
 - [Inbox](docs/Inbox.md)
 - [ListConversationMessagesResponse](docs/ListConversationMessagesResponse.md)
 - [ListConversationsResponse](docs/ListConversationsResponse.md)
 - [ListDomainsResponse](docs/ListDomainsResponse.md)
 - [ListEventsResponse](docs/ListEventsResponse.md)
 - [ListInboxesResponse](docs/ListInboxesResponse.md)
 - [ListTagsResponse](docs/ListTagsResponse.md)
 - [ListWebhookDeliveriesResponse](docs/ListWebhookDeliveriesResponse.md)
 - [ListWebhooksResponse](docs/ListWebhooksResponse.md)
 - [Message](docs/Message.md)
 - [MessageEventData](docs/MessageEventData.md)
 - [MessageFailedEvent](docs/MessageFailedEvent.md)
 - [MessageFailedEventData](docs/MessageFailedEventData.md)
 - [MessageOpenedEvent](docs/MessageOpenedEvent.md)
 - [MessageOpenedEventData](docs/MessageOpenedEventData.md)
 - [MessageReceivedEvent](docs/MessageReceivedEvent.md)
 - [MessageSentEvent](docs/MessageSentEvent.md)
 - [MessageSpamEvent](docs/MessageSpamEvent.md)
 - [NextAction](docs/NextAction.md)
 - [Note](docs/Note.md)
 - [PingEvent](docs/PingEvent.md)
 - [PingEventData](docs/PingEventData.md)
 - [Problem](docs/Problem.md)
 - [PutEventCheckpointRequest](docs/PutEventCheckpointRequest.md)
 - [PutEventCheckpointResponse](docs/PutEventCheckpointResponse.md)
 - [RedeliverWebhookDeliveryResponse](docs/RedeliverWebhookDeliveryResponse.md)
 - [Remedy](docs/Remedy.md)
 - [ReplyToMessageRequest](docs/ReplyToMessageRequest.md)
 - [ReplyToMessageResponse](docs/ReplyToMessageResponse.md)
 - [RotateWebhookSecretResponse](docs/RotateWebhookSecretResponse.md)
 - [SearchHit](docs/SearchHit.md)
 - [SearchMessagesRequest](docs/SearchMessagesRequest.md)
 - [SearchMessagesResponse](docs/SearchMessagesResponse.md)
 - [SendEmailRequest](docs/SendEmailRequest.md)
 - [SendEmailResponse](docs/SendEmailResponse.md)
 - [SentMessage](docs/SentMessage.md)
 - [SetMessageTagsRequest](docs/SetMessageTagsRequest.md)
 - [SetMessageTagsResponse](docs/SetMessageTagsResponse.md)
 - [Tag](docs/Tag.md)
 - [TestWebhookResponse](docs/TestWebhookResponse.md)
 - [UpdateConversationRequest](docs/UpdateConversationRequest.md)
 - [UpdateConversationResponse](docs/UpdateConversationResponse.md)
 - [UpdateInboxRequest](docs/UpdateInboxRequest.md)
 - [UpdateInboxResponse](docs/UpdateInboxResponse.md)
 - [UpdateWebhookRequest](docs/UpdateWebhookRequest.md)
 - [UpdateWebhookResponse](docs/UpdateWebhookResponse.md)
 - [VerifyDomainResponse](docs/VerifyDomainResponse.md)
 - [Webhook](docs/Webhook.md)
 - [WebhookDelivery](docs/WebhookDelivery.md)
 - [WebhookWithSecret](docs/WebhookWithSecret.md)

</details>
<!-- END GENERATED:models -->

## Versioning

<!-- BEGIN GENERATED:versioning -->
The client follows the Elastic Email Inbox API v1. Versions and release notes are listed in [GitHub Releases](https://github.com/ElasticEmail/elasticemail-inbox-bash/releases). The current version is in the [`VERSION`](VERSION) file.

The API is versioned in its path (`/v1`) and only grows within a version: new operations, new optional fields, new event types. Write your code to ignore fields and event types it doesn't know.

<details>
<summary>Build details</summary>

- API version: 1.0.0
- SDK version: 1.0.0
- Generator version: 7.27.0
- Build package: `org.openapitools.codegen.languages.BashClientCodegen`

</details>
<!-- END GENERATED:versioning -->

## Contributing

<!-- BEGIN GENERATED:contributing -->
Contributions are welcome. Most of this client is generated from the Elastic Email Inbox OpenAPI document, and a change to generated code here is overwritten by the next release. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

- 🐛 [Report a bug](https://github.com/ElasticEmail/elasticemail-inbox-bash/issues/new?template=bug_report.md)
- 💡 [Request a feature](https://github.com/ElasticEmail/elasticemail-inbox-bash/issues/new?template=feature_request.md)
- 🔒 [Report a security issue](SECURITY.md)

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).
<!-- END GENERATED:contributing -->

## Support

<!-- BEGIN GENERATED:support -->
> [!IMPORTANT]
> The fastest way to get help is the **chat widget in [Elastic Email Inbox](https://inbox.elasticemail.com)**. Support can help with your account, inboxes, domains and API questions.

- 💬 [Chat with support in Inbox](https://inbox.elasticemail.com) (preferred)
- 📄 [OpenAPI document](https://api.inbox.elasticemail.com/v1/openapi.json)
- 🤖 [MCP server setup](https://github.com/ElasticEmail/elasticemail-inbox-mcp)
- 🐛 [GitHub issues](https://github.com/ElasticEmail/elasticemail-inbox-bash/issues), for bugs in this SDK only
<!-- END GENERATED:support -->

## License

<!-- BEGIN GENERATED:license -->
Released under the [MIT License](LICENSE). Copyright © 2026 Elastic Email.
<!-- END GENERATED:license -->
