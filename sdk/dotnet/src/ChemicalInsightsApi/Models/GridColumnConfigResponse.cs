using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Column definition for a UI grid.
/// </summary>
public record GridColumnConfigResponse
{
    /// <summary>
    /// Primary key for the grid column.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("gridColumnId")]
    public long? GridColumnId { get; init; }

    /// <summary>
    /// Field name from the dataset mapped to this column.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fieldName")]
    public string? FieldName { get; init; }

    /// <summary>
    /// Display label for the column header.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("headerName")]
    public string? HeaderName { get; init; }

    /// <summary>
    /// Order in which the column appears in the grid.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayOrder")]
    public int? DisplayOrder { get; init; }

    /// <summary>
    /// Logical data type of the column.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dataType")]
    public string? DataType { get; init; }

    /// <summary>
    /// Indicates if the column is visible by default.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("visibleDefault")]
    public bool? VisibleDefault { get; init; }

    /// <summary>
    /// Indicates if sorting is enabled.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sortable")]
    public bool? Sortable { get; init; }

    /// <summary>
    /// Indicates if column resizing is allowed.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("resizable")]
    public bool? Resizable { get; init; }

    /// <summary>
    /// Indicates if filtering is enabled.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("filterable")]
    public bool? Filterable { get; init; }

    /// <summary>
    /// Type of filter to apply (text, number, date, set, boolean, none).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("filterType")]
    public string? FilterType { get; init; }

    /// <summary>
    /// Fixed column width.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("width")]
    public int? Width { get; init; }

    /// <summary>
    /// Minimum column width.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("minWidth")]
    public int? MinWidth { get; init; }

    /// <summary>
    /// Maximum column width.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxWidth")]
    public int? MaxWidth { get; init; }

    /// <summary>
    /// Flex grow value for responsive layout. Defaults to a non-zero value when width is not set.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("flex")]
    public int? Flex { get; init; }

    /// <summary>
    /// Column pin position (left or right).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pinned")]
    public string? Pinned { get; init; }

    /// <summary>
    /// Indicates if the cell is editable.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("editable")]
    public bool? Editable { get; init; }

    /// <summary>
    /// Indicates if cell text should wrap.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("wrapText")]
    public bool? WrapText { get; init; }

    /// <summary>
    /// Indicates if row height auto-adjusts based on content.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("autoHeight")]
    public bool? AutoHeight { get; init; }

    /// <summary>
    /// Indicates if the column participates in row grouping.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowGroup")]
    public bool? RowGroup { get; init; }

    /// <summary>
    /// Order of grouping when multiple columns are grouped (0-based).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowGroupIndex")]
    public int? RowGroupIndex { get; init; }

    /// <summary>
    /// Default sort direction (asc, desc).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sortDefaultDirection")]
    public string? SortDefaultDirection { get; init; }

    /// <summary>
    /// Priority of default sorting when multiple columns are sorted.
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
    /// Tooltip text for column header.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("headerTooltip")]
    public string? HeaderTooltip { get; init; }

    /// <summary>
    /// Label to use when exporting data.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exportLabel")]
    public string? ExportLabel { get; init; }

    /// <summary>
    /// Indicates whether the column definition is active.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isActive")]
    public bool? IsActive { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
