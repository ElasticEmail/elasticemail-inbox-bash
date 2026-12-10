# DomainsApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createDomain**](DomainsApi.md#createDomain) | **POST** /domains | Add a domain
[**deleteDomain**](DomainsApi.md#deleteDomain) | **DELETE** /domains/{domain} | Delete a domain
[**getDomain**](DomainsApi.md#getDomain) | **GET** /domains/{domain} | Get a domain
[**getDomainConnect**](DomainsApi.md#getDomainConnect) | **GET** /domains/{domain}/domain-connect | Get a Domain Connect link for a domain
[**getDomainZoneFile**](DomainsApi.md#getDomainZoneFile) | **GET** /domains/{domain}/zone-file | Get the zone file of a domain
[**listDomains**](DomainsApi.md#listDomains) | **GET** /domains | List domains
[**verifyDomain**](DomainsApi.md#verifyDomain) | **POST** /domains/{domain}/verify | Verify a domain



## createDomain

Add a domain

Add a custom e-mail domain, the same as Settings → Domains: it is registered at Elastic Email and starts 'pending'. Publish its 'dns_records' (or the zone file, or the Domain Connect link), then verify it. The name is trimmed and lower-cased and one trailing dot is dropped ('Acme.com.' → 'acme.com'), as in every '{domain}' path. A domain can belong to one organization only. Needs the Modify domains access level.

### Example

```bash
ElasticEmailInbox createDomain Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createDomainRequest** | [**CreateDomainRequest**](CreateDomainRequest.md) |  |
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]

### Return type

[**CreateDomainResponse**](CreateDomainResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## deleteDomain

Delete a domain

Delete a domain the same way Settings does: every inbox on it is deleted with its conversations, and Inbox also tries to remove the domain at Elastic Email (best effort: if that fails the domain is still deleted in Inbox). This cannot be undone. Needs the Modify domains access level.

### Example

```bash
ElasticEmailInbox deleteDomain domain=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. 'acme.com' | [default to null]

### Return type

[**DeleteDomainResponse**](DeleteDomainResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getDomain

Get a domain

Read one domain of the organization by name: its verification status and the DNS records to publish. Needs the View domains access level.

### Example

```bash
ElasticEmailInbox getDomain domain=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. 'acme.com' | [default to null]

### Return type

[**GetDomainResponse**](GetDomainResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getDomainConnect

Get a Domain Connect link for a domain

Looks up the domain's DNS provider (Domain Connect discovery) and, when it supports Inbox's template, answers a signed link that publishes the domain's DNS records there after the user approves it. Never fails because of the provider: 'supported: false' with a 'reason' instead. Needs the Modify domains access level.

### Example

```bash
ElasticEmailInbox getDomainConnect domain=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. 'acme.com' | [default to null]

### Return type

[**GetDomainConnectResponse**](GetDomainConnectResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## getDomainZoneFile

Get the zone file of a domain

The DNS records the domain needs as a BIND zone-file snippet, to import at the DNS provider. REST answers 'text/plain' (download it with curl -OJ); the MCP tool answers JSON with the text in 'zone_file'. Names are fully qualified with a trailing dot, so no '$ORIGIN' is needed; TXT values are quoted and split into 255-byte strings. Needs the View domains access level.

### Example

```bash
ElasticEmailInbox getDomainZoneFile domain=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. 'acme.com' | [default to null]

### Return type

**string**

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: text/plain, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## listDomains

List domains

List the custom e-mail domains of the organization (Settings → Domains), newest first, with the DNS records each one needs. Needs the View domains access level.

### Example

```bash
ElasticEmailInbox listDomains  status=value  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **string** | Only domains in this status | [optional] [default to null]
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListDomainsResponse**](ListDomainsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## verifyDomain

Verify a domain

Check the DNS records of a domain now, the same as the Verify button in Settings → Domains. Answers the domain with its new 'status' ('verified', or 'failed' with 'verified: false' on the records still missing). DNS changes can take a while to propagate; retry later rather than in a loop. Needs the Modify domains access level.

### Example

```bash
ElasticEmailInbox verifyDomain domain=value Idempotency-Key:value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domain** | **string** | Domain name, e.g. 'acme.com' | [default to null]
 **idempotencyKey** | **string** | Client-generated key (1-128 of A-Z a-z 0-9 _ -). A retry with the same key and body within 24 h returns the stored response with 'Idempotent-Replay: true'; the same key with a different body is a 409 'idempotency_key_reused'. | [optional] [default to null]
 **body** | **map** |  | [optional]

### Return type

[**VerifyDomainResponse**](VerifyDomainResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

