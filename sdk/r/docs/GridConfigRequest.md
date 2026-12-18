# chemicalinsights::GridConfigRequest

Request body for creating a new UI grid configuration.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**gridKey** | **character** | Unique logical identifier for the grid. Must not already exist. | [optional] 
**gridName** | **character** | Human-readable name of the grid. | [optional] 
**description** | **character** | Optional description of the grid purpose. | [optional] 
**datasetKey** | **character** | Reference key identifying the data source or dataset contract. | [optional] 
**versionNo** | **integer** | Version number of the grid definition. Defaults to 1. | [optional] 
**status** | **character** | Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED. | [optional] 
**isActive** | **character** | Indicates whether the grid definition is active. Defaults to true. | [optional] 
**paginationEnabled** | **character** | Indicates whether pagination is enabled. Defaults to true. | [optional] 
**pageSizeDefault** | **integer** | Default number of rows per page. Must be greater than 0. Defaults to 25. | [optional] 
**pageSizeMax** | **integer** | Maximum allowed rows per page. Must be &gt;&#x3D; pageSizeDefault. Defaults to 500. | [optional] 
**rowSelectionMode** | **character** | Row selection behavior. Must be single, multiple, or none. | [optional] 
**defaultSortEnabled** | **character** | Indicates whether default sorting is applied. Defaults to false. | [optional] 
**groupDisplayType** | **character** | Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows. | [optional] 
**detailGridKey** | **character** | Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid and must not equal gridKey. | [optional] 


