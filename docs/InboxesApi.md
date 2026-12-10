# InboxesApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createInbox**](InboxesApi.md#createInbox) | **POST** /inboxes | Create an inbox
[**deleteInbox**](InboxesApi.md#deleteInbox) | **DELETE** /inboxes/{inbox_id} | Delete an inbox
[**getInbox**](InboxesApi.md#getInbox) | **GET** /inboxes/{inbox_id} | Get an inbox
[**listInboxes**](InboxesApi.md#listInboxes) | **GET** /inboxes | List inboxes
[**updateInbox**](InboxesApi.md#updateInbox) | **PATCH** /inboxes/{inbox_id} | Update an inbox



## createInbox

Create an inbox

Create a shared inbox for an existing mailbox ('type: shared', then forward the mailbox to 'forwarding_address'), or a mailbox on a verified domain ('type: domain'). Needs the same access levels as Settings: Modify organization settings for shared inboxes, Modify domains for domain inboxes.

### Example

```bash
ElasticEmailInbox createInbox Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createInboxRequest** | [**CreateInboxRequest**](CreateInboxRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**CreateInboxResponse**](CreateInboxResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## deleteInbox

Delete an inbox

Delete an inbox the same way Settings does: a shared inbox is soft deleted (hidden at once, purged after 30 days, support can restore it); a domain inbox has its address removed from the domain.

### Example

```bash
ElasticEmailInbox deleteInbox inbox_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboxId** | **string** | Inbox id | [default to null]

### Return type

[**DeleteInboxResponse**](DeleteInboxResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getInbox

Get an inbox

Read one inbox by id.

### Example

```bash
ElasticEmailInbox getInbox inbox_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboxId** | **string** | Inbox id | [default to null]

### Return type

[**GetInboxResponse**](GetInboxResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listInboxes

List inboxes

List the email inboxes of the organization, newest first. An inbox-restricted key only sees its own inboxes.

### Example

```bash
ElasticEmailInbox listInboxes  type=value  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **type** | **string** | Only this inbox type | [optional] [default to null]
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListInboxesResponse**](ListInboxesResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## updateInbox

Update an inbox

Change the avatar color of an inbox, or the address of a shared inbox (a domain inbox keeps its address: create a new one instead). Needs Modify organization settings, like Settings → Shared inboxes.

### Example

```bash
ElasticEmailInbox updateInbox inbox_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inboxId** | **string** | Inbox id | [default to null]
 **updateInboxRequest** | [**UpdateInboxRequest**](UpdateInboxRequest.md) |  | [optional]

### Return type

[**UpdateInboxResponse**](UpdateInboxResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

