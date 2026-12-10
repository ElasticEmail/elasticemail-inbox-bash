# WebhooksApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createWebhook**](WebhooksApi.md#createWebhook) | **POST** /webhooks | Create a webhook endpoint
[**deleteWebhook**](WebhooksApi.md#deleteWebhook) | **DELETE** /webhooks/{webhook_id} | Delete a webhook endpoint
[**getWebhook**](WebhooksApi.md#getWebhook) | **GET** /webhooks/{webhook_id} | Get a webhook endpoint
[**listWebhookDeliveries**](WebhooksApi.md#listWebhookDeliveries) | **GET** /webhooks/{webhook_id}/deliveries | List deliveries of a webhook
[**listWebhooks**](WebhooksApi.md#listWebhooks) | **GET** /webhooks | List webhook endpoints
[**redeliverWebhookDelivery**](WebhooksApi.md#redeliverWebhookDelivery) | **POST** /webhooks/{webhook_id}/deliveries/{delivery_id}/redeliver | Redeliver an event
[**rotateWebhookSecret**](WebhooksApi.md#rotateWebhookSecret) | **POST** /webhooks/{webhook_id}/rotate-secret | Rotate the signing secret
[**testWebhook**](WebhooksApi.md#testWebhook) | **POST** /webhooks/{webhook_id}/test | Send a test ping
[**updateWebhook**](WebhooksApi.md#updateWebhook) | **PATCH** /webhooks/{webhook_id} | Update a webhook endpoint



## createWebhook

Create a webhook endpoint

Register an https endpoint for events. The response carries the signing secret once; verify every request with it (Standard Webhooks: 'webhook-id', 'webhook-timestamp', 'webhook-signature').

### Example

```bash
ElasticEmailInbox createWebhook Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createWebhookRequest** | [**CreateWebhookRequest**](CreateWebhookRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**CreateWebhookResponse**](CreateWebhookResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## deleteWebhook

Delete a webhook endpoint

Delete the endpoint. Queued retries stop; the event feed keeps the events.

### Example

```bash
ElasticEmailInbox deleteWebhook webhook_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]

### Return type

[**DeleteWebhookResponse**](DeleteWebhookResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getWebhook

Get a webhook endpoint

Read one webhook endpoint, including its failure streak and why it was disabled. The signing secret is never returned here.

### Example

```bash
ElasticEmailInbox getWebhook webhook_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]

### Return type

[**GetWebhookResponse**](GetWebhookResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listWebhookDeliveries

List deliveries of a webhook

Recent delivery attempts to this endpoint, newest first: status, response code, duration, error and next retry (kept 30 days).

### Example

```bash
ElasticEmailInbox listWebhookDeliveries webhook_id=value  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListWebhookDeliveriesResponse**](ListWebhookDeliveriesResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listWebhooks

List webhook endpoints

List the webhook endpoints of the organization, newest first. A key restricted to inboxes only sees endpoints filtered to its inboxes.

### Example

```bash
ElasticEmailInbox listWebhooks  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListWebhooksResponse**](ListWebhooksResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## redeliverWebhookDelivery

Redeliver an event

Send the delivery again (same event id and payload, fresh retry schedule).

### Example

```bash
ElasticEmailInbox redeliverWebhookDelivery webhook_id=value delivery_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]
 **deliveryId** | **string** | Delivery id | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **body** | **map** |  | [optional]

### Return type

[**RedeliverWebhookDeliveryResponse**](RedeliverWebhookDeliveryResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## rotateWebhookSecret

Rotate the signing secret

Issue a new signing secret, returned once. For 24 hours requests carry two signatures (new and old secret) so receivers can switch without dropping events.

### Example

```bash
ElasticEmailInbox rotateWebhookSecret webhook_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **body** | **map** |  | [optional]

### Return type

[**RotateWebhookSecretResponse**](RotateWebhookSecretResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## testWebhook

Send a test ping

Queue a signed 'ping' event to this endpoint only. Check the result with the deliveries list a few seconds later.

### Example

```bash
ElasticEmailInbox testWebhook webhook_id=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **body** | **map** |  | [optional]

### Return type

[**TestWebhookResponse**](TestWebhookResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## updateWebhook

Update a webhook endpoint

Change the URL, event types, inbox filter, description, or enable / disable the endpoint. Enabling clears 'disabled_reason' and the failure streak.

### Example

```bash
ElasticEmailInbox updateWebhook webhook_id=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhookId** | **string** | Webhook endpoint id | [default to null]
 **updateWebhookRequest** | [**UpdateWebhookRequest**](UpdateWebhookRequest.md) |  | [optional]

### Return type

[**UpdateWebhookResponse**](UpdateWebhookResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

