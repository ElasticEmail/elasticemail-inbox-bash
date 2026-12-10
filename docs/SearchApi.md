# SearchApi

All URIs are relative to */v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**searchMessages**](SearchApi.md#searchMessages) | **POST** /search | Search messages



## searchMessages

Search messages

Full-text search over message text, subject and sender (the Help Desk search index), newest first, with the conversation filters plus a date range. Each hit carries highlight snippets. Internal notes are searched only with include_notes=true. Spam is not searched. Results include inbox_name. To find conversations in a named inbox, omit inbox_id and match inbox_name, then filter with that row's inbox_id.

### Example

```bash
ElasticEmailInbox searchMessages
```

### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **searchMessagesRequest** | [**SearchMessagesRequest**](SearchMessagesRequest.md) |  |

### Return type

[**SearchMessagesResponse**](SearchMessagesResponse.md)

### Authorization

[ApiKeyBearer](../README.md#ApiKeyBearer)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

