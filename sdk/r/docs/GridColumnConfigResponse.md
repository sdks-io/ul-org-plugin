# chemicalinsights::GridColumnConfigResponse

Column definition for a UI grid.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**gridColumnId** | **integer** | Primary key for the grid column. | [optional] 
**fieldName** | **character** | Field name from the dataset mapped to this column. | [optional] 
**headerName** | **character** | Display label for the column header. | [optional] 
**displayOrder** | **integer** | Order in which the column appears in the grid. | [optional] 
**dataType** | **character** | Logical data type of the column. | [optional] 
**visibleDefault** | **character** | Indicates if the column is visible by default. | [optional] 
**sortable** | **character** | Indicates if sorting is enabled. | [optional] 
**resizable** | **character** | Indicates if column resizing is allowed. | [optional] 
**filterable** | **character** | Indicates if filtering is enabled. | [optional] 
**filterType** | **character** | Type of filter to apply (text, number, date, set, boolean, none). | [optional] 
**width** | **integer** | Fixed column width. | [optional] 
**minWidth** | **integer** | Minimum column width. | [optional] 
**maxWidth** | **integer** | Maximum column width. | [optional] 
**flex** | **integer** | Flex grow value for responsive layout. Defaults to a non-zero value when width is not set. | [optional] 
**pinned** | **character** | Column pin position (left or right). | [optional] 
**editable** | **character** | Indicates if the cell is editable. | [optional] 
**wrapText** | **character** | Indicates if cell text should wrap. | [optional] 
**autoHeight** | **character** | Indicates if row height auto-adjusts based on content. | [optional] 
**rowGroup** | **character** | Indicates if the column participates in row grouping. | [optional] 
**rowGroupIndex** | **integer** | Order of grouping when multiple columns are grouped (0-based). | [optional] 
**sortDefaultDirection** | **character** | Default sort direction (asc, desc). | [optional] 
**sortDefaultOrder** | **integer** | Priority of default sorting when multiple columns are sorted. | [optional] 
**tooltipField** | **character** | Field used for tooltip content. | [optional] 
**headerTooltip** | **character** | Tooltip text for column header. | [optional] 
**exportLabel** | **character** | Label to use when exporting data. | [optional] 
**isActive** | **character** | Indicates whether the column definition is active. | [optional] 


