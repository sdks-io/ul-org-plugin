# chemicalinsights::GridConfigResponse

UI grid configuration including grid metadata and ordered column definitions.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**gridId** | **integer** | Primary key for the grid. | [optional] 
**gridKey** | **character** | Unique logical identifier for the grid used by frontend and APIs. | [optional] 
**gridName** | **character** | Human-readable name of the grid. | [optional] 
**description** | **character** | Optional description of the grid purpose. | [optional] 
**datasetKey** | **character** | Reference key identifying the data source or dataset contract. | [optional] 
**versionNo** | **integer** | Version number of the grid definition. | [optional] 
**status** | **character** | Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED. | [optional] 
**isActive** | **character** | Indicates whether the grid definition is active. | [optional] 
**paginationEnabled** | **character** | Indicates whether pagination is enabled. | [optional] 
**pageSizeDefault** | **integer** | Default number of rows per page. | [optional] 
**pageSizeMax** | **integer** | Maximum allowed number of rows per page. | [optional] 
**rowSelectionMode** | **character** | Row selection behavior (single, multiple, none). | [optional] 
**defaultSortEnabled** | **character** | Indicates if default sorting is applied. | [optional] 
**groupDisplayType** | **character** | Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows). | [optional] 
**detailGridKey** | **character** | Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids. | [optional] 
**detailGrid** | **object** | Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one level deep only. (Recursive: same shape as &#x60;GridConfigResponse&#x60;.) | [optional] 
**columns** | [**array[GridColumnConfigResponse]**](GridColumnConfigResponse.md) |  | [optional] 


