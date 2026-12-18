using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Request body for creating a new column definition for a UI grid.
/// </summary>
public record GridColumnConfigRequest
{
    /// <summary>
    /// Field name from the dataset mapped to this column. Must be unique within the grid.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fieldName")]
    public string? FieldName { get; init; }

    /// <summary>
    /// Display label shown in the grid column header.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("headerName")]
    public string? HeaderName { get; init; }

    /// <summary>
    /// Order in which the column appears. Must be unique within the grid.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayOrder")]
    public int? DisplayOrder { get; init; }

    /// <summary>
    /// Logical data type: string, text, number, integer, decimal, boolean, date, datetime, enum, or link.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dataType")]
    public string? DataType { get; init; }

    /// <summary>
    /// Indicates whether the column is visible by default. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("visibleDefault")]
    public bool? VisibleDefault { get; init; }

    /// <summary>
    /// Indicates whether sorting is enabled. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sortable")]
    public bool? Sortable { get; init; }

    /// <summary>
    /// Indicates whether column resizing is allowed. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("resizable")]
    public bool? Resizable { get; init; }

    /// <summary>
    /// Indicates whether filtering is enabled. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("filterable")]
    public bool? Filterable { get; init; }

    /// <summary>
    /// Type of filter to apply: text, number, date, set, boolean, or none.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("filterType")]
    public string? FilterType { get; init; }

    /// <summary>
    /// Fixed column width in pixels. If provided, flex must be null and value must be &gt; 0.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("width")]
    public int? Width { get; init; }

    /// <summary>
    /// Minimum column width in pixels. Must be &gt; 0 when provided.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("minWidth")]
    public int? MinWidth { get; init; }

    /// <summary>
    /// Maximum column width in pixels. Must be &gt; 0 and &gt;= minWidth when provided.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxWidth")]
    public int? MaxWidth { get; init; }

    /// <summary>
    /// Flex grow value. Required when width is null. Must be &gt; 0.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("flex")]
    public int? Flex { get; init; }

    /// <summary>
    /// Column pin position: left or right. Null means unpinned.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pinned")]
    public string? Pinned { get; init; }

    /// <summary>
    /// Indicates whether cells in this column are editable. Defaults to false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("editable")]
    public bool? Editable { get; init; }

    /// <summary>
    /// Indicates whether cell text should wrap. Defaults to false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("wrapText")]
    public bool? WrapText { get; init; }

    /// <summary>
    /// Indicates whether row height auto-adjusts based on content. Defaults to false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("autoHeight")]
    public bool? AutoHeight { get; init; }

    /// <summary>
    /// Indicates whether this column participates in row grouping. Defaults to false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowGroup")]
    public bool? RowGroup { get; init; }

    /// <summary>
    /// Zero-based grouping order. Required when rowGroup is true. Must be null when rowGroup is false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowGroupIndex")]
    public int? RowGroupIndex { get; init; }

    /// <summary>
    /// Default sort direction: asc or desc. Null means no default sort.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sortDefaultDirection")]
    public string? SortDefaultDirection { get; init; }

    /// <summary>
    /// Priority of default sorting when multiple columns are sorted. Must be &gt;= 0 when provided.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sortDefaultOrder")]
    public int? SortDefaultOrder { get; init; }

    /// <summary>
    /// Field used for tooltip content.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tooltipField")]
    public string? TooltipField { get; init; }

    /// <summary>
    /// Tooltip text displayed on the column header.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("headerTooltip")]
    public string? HeaderTooltip { get; init; }

    /// <summary>
    /// Label used when exporting this column.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exportLabel")]
    public string? ExportLabel { get; init; }

    /// <summary>
    /// Indicates whether the column definition is active. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isActive")]
    public bool? IsActive { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
