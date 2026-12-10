# Elastic Email Inbox Bash SDK examples

Each example is one file you can run on its own. It reads your API key from `INBOX_API_KEY` and its other
inputs from the environment variables listed in its walkthrough.

## Install

Bash 4.3 or later, cURL and [jq](https://jqlang.org). Download the client into the directory you run the examples from:

```bash
curl -fsSLO https://github.com/ElasticEmail/elasticemail-inbox-bash/releases/latest/download/ElasticEmailInbox
chmod u+x ElasticEmailInbox
```

`verifyWebhook.sh` also needs `webhooks.sh` from this repository in the same directory, plus socat and OpenSSL.

## Examples

| Example | File | Scopes |
| --- | --- | --- |
| [List inboxes](functions/listInboxes.md) | `listInboxes.sh` | `inboxes:read` |
| [Page through open conversations](functions/listOpenConversations.md) | `listOpenConversations.sh` | `conversations:read` |
| [Read a conversation and download an attachment](functions/readConversation.md) | `readConversation.sh` | `conversations:read`, `messages:read` |
| [Send an email with an idempotency key](functions/sendEmail.md) | `sendEmail.sh` | `messages:send` |
| [Reply to a message and add an internal note](functions/replyAndAddNote.md) | `replyAndAddNote.sh` | `messages:write` |
| [Assign and close conversations in bulk](functions/bulkUpdateConversations.md) | `bulkUpdateConversations.sh` | `conversations:write` |
| [Search messages](functions/searchMessages.md) | `searchMessages.sh` | `messages:read` |
| [Create a webhook endpoint](functions/createWebhook.md) | `createWebhook.sh` | `webhooks:write` |
| [Receive webhooks and verify the signature](functions/verifyWebhook.md) | `verifyWebhook.sh` | none |
| [Follow the event feed](functions/followEvents.md) | `followEvents.sh` | `events:subscribe` |
| [Add and verify a custom domain](functions/addDomain.md) | `addDomain.sh` | `domains:write` |
| [Handle errors and rate limits](functions/handleErrors.md) | `handleErrors.sh` | `inboxes:read` |

## Run one

```bash
export INBOX_API_KEY=cdk_live_...
bash listInboxes.sh
```

Create a key in [Settings → API keys](https://inbox.elasticemail.com/dashboard/settings/apikeys). Give it only the scopes the examples you run need.
