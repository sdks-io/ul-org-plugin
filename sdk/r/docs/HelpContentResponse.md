# chemicalinsights::HelpContentResponse

A single UI help content record.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Primary key for the help content record. | 
**lookupKey** | **character** | Unique key used by the frontend to resolve help content. | [optional] 
**displayType** | **character** | Display type of the help content: tooltip or panel. | [optional] 
**title** | **character** | Title of the help content. Required for panel type; optional for tooltip. | [optional] 
**contentSource** | **character** | Source of the content: static (markdown_text) or attribute (content_attribute). | [optional] 
**markdownText** | **character** | Static Markdown content when contentSource is static. | [optional] 
**contentAttribute** | **character** | Attribute name from the current UI data object when contentSource is attribute. | [optional] 
**updateDate** | **character** | Timestamp of the last update. | [optional] 
**updateBy** | **character** | User or process that last updated the record. | [optional] 


