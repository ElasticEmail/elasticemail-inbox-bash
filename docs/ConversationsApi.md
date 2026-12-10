# ConversationsApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**batchUpdateConversations**](ConversationsApi.md#batchUpdateConversations) | **POST** /conversations/batch | Update many conversations
[**getConversation**](ConversationsApi.md#getConversation) | **GET** /conversations/{conversation_id} | Get a conversation
[**listConversations**](ConversationsApi.md#listConversations) | **GET** /conversations | List conversations
[**updateConversation**](ConversationsApi.md#updateConversation) | **PATCH** /conversations/{conversation_id} | Update a conversation



## batchUpdateConversations

Update many conversations

Set the status and/or the assigned agent of up to 100 conversations in one call, with the Help Desk bulk actions. Per-conversation failures are listed, not thrown. Assignment runs first, then the status for the conversations that were assigned.

### Example

```bash
ElasticEmailInbox batchUpdateConversations Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **batchUpdateConversationsRequest** | [**BatchUpdateConversationsRequest**](BatchUpdateConversationsRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**BatchUpdateConversationsResponse**](BatchUpdateConversationsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getConversation

Get a conversation

Read one Help Desk conversation: inbox, status, assignee, team, counters and timestamps. Messages are a separate call (list_messages).

### Example

```bash
ElasticEmailInbox getConversation conversation_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **string** | Conversation id | [default to null]

### Return type

[**GetConversationResponse**](GetConversationResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listConversations

List conversations

List Help Desk conversations (email, live chat, SMS), most recent activity first. Filter by inbox, status, assignee, team, tag, channel type and creation or activity dates. Spam is excluded unless is_spam=true. An inbox-restricted key only sees its inboxes. Results include inbox_name. To find conversations in a named inbox, omit inbox_id and match inbox_name, then filter with that row's inbox_id.

### Example

```bash
ElasticEmailInbox listConversations  inbox_id=value  status=value  channel_type=value  assignee_id=value  team_id=value  tag_id=value  is_spam=value  created_after=value  created_before=value  updated_after=value  updated_before=value  include_total=value  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboxId** | **string** | Only conversations of this inbox (channel) | [optional] [default to null]
 **status** | **string** | Simple 'open', 'closed' or 'snoozed' (matches every stored status it summarises: open = unread, read, active; closed = inactive, done, archived), or one exact stored status ('unread', 'read', 'active', 'inactive', 'snoozed', 'done', 'archived', as in 'status_detail'). | [optional] [default to null]
 **channelType** | **string** |  | [optional] [default to null]
 **assigneeId** | **string** | Assigned agent id, or 'none' for conversations without an agent | [optional] [default to null]
 **teamId** | **string** | Assigned team id, or 'none' for conversations without a team | [optional] [default to null]
 **tagId** | **string** | Only conversations with a message carrying this tag | [optional] [default to null]
 **isSpam** | **boolean** | true: only the Spam folder (30-day retention) | [optional] [default to null]
 **createdAfter** | **string** | Created at or after (ISO-8601) | [optional] [default to null]
 **createdBefore** | **string** | Created before (ISO-8601) | [optional] [default to null]
 **updatedAfter** | **string** | Last activity ('updated_at') at or after (ISO-8601); use it to poll for changes | [optional] [default to null]
 **updatedBefore** | **string** | Last activity before (ISO-8601) | [optional] [default to null]
 **includeTotal** | **boolean** | Set to true when the user asks how many conversations match. The response then includes total_count, the number of matches across all pages. | [optional] [default to null]
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListConversationsResponse**](ListConversationsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## updateConversation

Update a conversation

Change the status (open, closed, snoozed), the assigned agent or the assigned team of a conversation. null unassigns. Assignments apply first (assigning reopens a closed conversation, as in the app), then the status. Same access levels and system messages as the Help Desk.

### Example

```bash
ElasticEmailInbox updateConversation conversation_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **conversationId** | **string** | Conversation id | [default to null]
 **updateConversationRequest** | [**UpdateConversationRequest**](UpdateConversationRequest.md) |  | [optional]

### Return type

[**UpdateConversationResponse**](UpdateConversationResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

