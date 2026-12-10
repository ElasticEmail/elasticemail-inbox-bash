# EventsApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getEventCheckpoint**](EventsApi.md#getEventCheckpoint) | **GET** /events/checkpoints/{consumer} | Get an event checkpoint
[**listEvents**](EventsApi.md#listEvents) | **GET** /events | List events
[**putEventCheckpoint**](EventsApi.md#putEventCheckpoint) | **PUT** /events/checkpoints/{consumer} | Save an event checkpoint



## getEventCheckpoint

Get an event checkpoint

Read a stored feed position. Checkpoints expire with the log (30 days without an update).

### Example

```bash
ElasticEmailInbox getEventCheckpoint consumer=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **consumer** | **string** | Name of the consuming agent or worker, 1-64 of A-Z a-z 0-9 _ . - | [default to null]

### Return type

[**GetEventCheckpointResponse**](GetEventCheckpointResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listEvents

List events

Read the event log oldest first: the same events (and ids) webhooks and the Socket.IO stream carry, kept 30 days. Pass next_cursor back as 'after'; with 'wait' the call holds until an event arrives (long polling). At-least-once: dedupe on event id.

### Example

```bash
ElasticEmailInbox listEvents  after=value  since=value  Specify as:  types=value1 types=value2 types=...  inbox_id=value  limit=value  wait=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **after** | **string** | 'next_cursor' of the previous call (exclusive). Omit to start at the oldest retained event. | [optional] [default to null]
 **since** | **string** | Start at the first event at or after this time (instead of 'after') | [optional] [default to null]
 **types** | [**array[string]**](string.md) | Only these event types (comma separated or repeated 'types[]'); default all | [optional] [default to null]
 **inboxId** | **string** | Only events of this inbox | [optional] [default to null]
 **limit** | **integer** |  | [optional] [default to 20]
 **wait** | **integer** | Long poll: when nothing newer than 'after' exists, hold up to this many seconds (max 30) for an event | [optional] [default to 0]

### Return type

[**ListEventsResponse**](ListEventsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## putEventCheckpoint

Save an event checkpoint

Store a feed position under a consumer name, so an agent can resume after a restart without keeping state. Per organization; the last write wins.

### Example

```bash
ElasticEmailInbox putEventCheckpoint consumer=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **consumer** | **string** | Name of the consuming agent or worker, 1-64 of A-Z a-z 0-9 _ . - | [default to null]
 **putEventCheckpointRequest** | [**PutEventCheckpointRequest**](PutEventCheckpointRequest.md) |  |

### Return type

[**PutEventCheckpointResponse**](PutEventCheckpointResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

