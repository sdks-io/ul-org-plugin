# chemicalinsights::LinkSpecResponse

A single active UI link specification.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**linkKey** | **character** | Unique key used by the frontend to resolve link behavior. | [optional] 
**linkType** | **character** | Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE. | [optional] 
**fixedUrl** | **character** | Static URL used when linkType is FIXED_URL. | [optional] 
**urlTemplate** | **character** | URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE. | [optional] 
**replacementAttributeName** | **character** | Name of the attribute from the current UI data object substituted into the urlTemplate. | [optional] 
**description** | **character** | Human-readable description of what this link does. | [optional] 


