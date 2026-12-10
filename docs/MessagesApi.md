# MessagesApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addNote**](MessagesApi.md#addNote) | **POST** /conversations/{conversation_id}/notes | Add an internal note
[**forwardMessage**](MessagesApi.md#forwardMessage) | **POST** /messages/{message_id}/forward | Forward a message
[**getMessage**](MessagesApi.md#getMessage) | **GET** /messages/{message_id} | Get a message
[**getMessageAttachment**](MessagesApi.md#getMessageAttachment) | **GET** /messages/{message_id}/attachments/{attachment_id} | Get a download URL for an attachment
[**listConversationMessages**](MessagesApi.md#listConversationMessages) | **GET** /conversations/{conversation_id}/messages | List the messages of a conversation
[**replyToMessage**](MessagesApi.md#replyToMessage) | **POST** /messages/{message_id}/reply | Reply to a message
[**sendEmail**](MessagesApi.md#sendEmail) | **POST** /inboxes/{inbox_id}/messages | Send a new e-mail
[**setMessageTags**](MessagesApi.md#setMessageTags) | **PUT** /messages/{message_id}/tags | Set the tags of a message



## addNote

Add an internal note

Add an internal note to a conversation. Notes are visible to teammates only and are never e-mailed.

### Example

```bash
ElasticEmailInbox addNote conversation_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **string** | Conversation id | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **addNoteRequest** | [**AddNoteRequest**](AddNoteRequest.md) |  | [optional]

### Return type

[**AddNoteResponse**](AddNoteResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## forwardMessage

Forward a message

Forward an e-mail to new recipients from the inbox of its conversation, as a new conversation (so their answers do not land in the original one). The body is your optional comment followed by the quoted original; the original attachments are attached again unless 'include_attachments' is false. Same delivery semantics as send_email.

### Example

```bash
ElasticEmailInbox forwardMessage message_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | Message id | [default to null]
 **forwardMessageRequest** | [**ForwardMessageRequest**](ForwardMessageRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**ForwardMessageResponse**](ForwardMessageResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getMessage

Get a message

Read one message by id, with headers, delivery status, SPF/DKIM/DMARC, attachment metadata and tags. An internal note is only returned with include_notes=true.

### Example

```bash
ElasticEmailInbox getMessage message_id=value  include_notes=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | Message id | [default to null]
 **includeNotes** | **boolean** | Also return internal notes (never sent to the customer). Needs the conversations:read scope in addition to messages:read. | [optional] [default to null]

### Return type

[**GetMessageResponse**](GetMessageResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getMessageAttachment

Get a download URL for an attachment

Returns the attachment metadata and a signed download URL valid for 5 minutes. The URL needs no API key; fetch it right away and request a new one when it expires. Attachments of internal notes need include_notes=true.

### Example

```bash
ElasticEmailInbox getMessageAttachment message_id=value attachment_id=value  include_notes=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | Message id | [default to null]
 **attachmentId** | **string** | Attachment id | [default to null]
 **includeNotes** | **boolean** | Also return internal notes (never sent to the customer). Needs the conversations:read scope in addition to messages:read. | [optional] [default to null]

### Return type

[**GetMessageAttachmentResponse**](GetMessageAttachmentResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listConversationMessages

List the messages of a conversation

Messages of one conversation, newest first: sender and recipients, subject, text and HTML, delivery status, SPF/DKIM/DMARC, attachment metadata and tags. Internal notes are left out unless include_notes=true.

### Example

```bash
ElasticEmailInbox listConversationMessages conversation_id=value  include_notes=value  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **string** | Conversation id | [default to null]
 **includeNotes** | **boolean** | Also return internal notes (never sent to the customer). Needs the conversations:read scope in addition to messages:read. | [optional] [default to null]
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListConversationMessagesResponse**](ListConversationMessagesResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## replyToMessage

Reply to a message

Answer an e-mail in its conversation, threaded on that message. 'reply_all: false' (default) writes only to the sender (Reply-To, else From). 'reply_all: true' is the app’s reply: the sender on To and the other original To/Cc recipients on Cc, without the inbox’s own addresses. 'cc' replaces the computed Cc; the original Bcc is never copied. Replying to a sent message follows up with its recipients. Same delivery semantics as send_email.

### Example

```bash
ElasticEmailInbox replyToMessage message_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | Message id | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **replyToMessageRequest** | [**ReplyToMessageRequest**](ReplyToMessageRequest.md) |  | [optional]

### Return type

[**ReplyToMessageResponse**](ReplyToMessageResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## sendEmail

Send a new e-mail

Start a new conversation in an inbox with an outbound e-mail, sent through Elastic Email from the inbox address (see 'from' in the response). Up to 50 recipients across to, cc and bcc. The call returns once the provider accepted the message ('status: sending'); a refused send stores nothing and answers 'send_failed', so retrying with the same Idempotency-Key is safe. When the provider gives no definite answer the message is kept and the call answers 'send_outcome_unknown' with its id ('status_recorded' says whether it could be marked status error; when false, read it with get_message); the Idempotency-Key then stays used ('idempotency_outcome_unknown'), so check the message before sending again with a new key.

### Example

```bash
ElasticEmailInbox sendEmail inbox_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboxId** | **string** | Inbox id | [default to null]
 **sendEmailRequest** | [**SendEmailRequest**](SendEmailRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**SendEmailResponse**](SendEmailResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## setMessageTags

Set the tags of a message

Replace the active tags of a message with tag_ids (an empty list removes them all). Archived tags already on the message are kept. Tags cannot be added in Spam. The list is written in one atomic step, so concurrent calls never mix (the last one wins). Same access levels, counters and events as tagging in the app.

### Example

```bash
ElasticEmailInbox setMessageTags message_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageId** | **string** | Message id | [default to null]
 **setMessageTagsRequest** | [**SetMessageTagsRequest**](SetMessageTagsRequest.md) |  |

### Return type

[**SetMessageTagsResponse**](SetMessageTagsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

