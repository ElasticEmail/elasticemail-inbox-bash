# TagsApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**listTags**](TagsApi.md#listTags) | **GET** /tags | List tags



## listTags

List tags

The active tags of the organization, by name. Use their ids with set_message_tags and the tag_id filters.

### Example

```bash
ElasticEmailInbox listTags  limit=value  cursor=value
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer** | Page size, 1-100 | [optional] [default to 20]
 **cursor** | **string** | 'next_cursor' from the previous page | [optional] [default to null]

### Return type

[**ListTagsResponse**](ListTagsResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: Not Applicable
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

