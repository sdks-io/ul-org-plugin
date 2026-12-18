# chemicalinsights::GridColumnConfigRequest

Request body for creating a new column definition for a UI grid.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**fieldName** | **character** | Field name from the dataset mapped to this column. Must be unique within the grid. | [optional] 
**headerName** | **character** | Display label shown in the grid column header. | [optional] 
**displayOrder** | **integer** | Order in which the column appears. Must be unique within the grid. | [optional] 
**dataType** | **character** | Logical data type: string, text, number, integer, decimal, boolean, date, datetime, enum, or link. | [optional] 
**visibleDefault** | **character** | Indicates whether the column is visible by default. Defaults to true. | [optional] 
**sortable** | **character** | Indicates whether sorting is enabled. Defaults to true. | [optional] 
**resizable** | **character** | Indicates whether column resizing is allowed. Defaults to true. | [optional] 
**filterable** | **character** | Indicates whether filtering is enabled. Defaults to true. | [optional] 
**filterType** | **character** | Type of filter to apply: text, number, date, set, boolean, or none. | [optional] 
**width** | **integer** | Fixed column width in pixels. If provided, flex must be null and value must be &gt; 0. | [optional] 
**minWidth** | **integer** | Minimum column width in pixels. Must be &gt; 0 when provided. | [optional] 
**maxWidth** | **integer** | Maximum column width in pixels. Must be &gt; 0 and &gt;&#x3D; minWidth when provided. | [optional] 
**flex** | **integer** | Flex grow value. Required when width is null. Must be &gt; 0. | [optional] 
**pinned** | **character** | Column pin position: left or right. Null means unpinned. | [optional] 
**editable** | **character** | Indicates whether cells in this column are editable. Defaults to false. | [optional] 
**wrapText** | **character** | Indicates whether cell text should wrap. Defaults to false. | [optional] 
**autoHeight** | **character** | Indicates whether row height auto-adjusts based on content. Defaults to false. | [optional] 
**rowGroup** | **character** | Indicates whether this column participates in row grouping. Defaults to false. | [optional] 
**rowGroupIndex** | **integer** | Zero-based grouping order. Required when rowGroup is true. Must be null when rowGroup is false. | [optional] 
**sortDefaultDirection** | **character** | Default sort direction: asc or desc. Null means no default sort. | [optional] 
**sortDefaultOrder** | **integer** | Priority of default sorting when multiple columns are sorted. Must be &gt;&#x3D; 0 when provided. | [optional] 
**tooltipField** | **character** | Field used for tooltip content. | [optional] 
**headerTooltip** | **character** | Tooltip text displayed on the column header. | [optional] 
**exportLabel** | **character** | Label used when exporting this column. | [optional] 
**isActive** | **character** | Indicates whether the column definition is active. Defaults to true. | [optional] 


