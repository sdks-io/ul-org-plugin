using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Request body for creating a new UI grid configuration.
/// </summary>
public record GridConfigRequest
{
    /// <summary>
    /// Unique logical identifier for the grid. Must not already exist.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("gridKey")]
    public string? GridKey { get; init; }

    /// <summary>
    /// Human-readable name of the grid.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("gridName")]
    public string? GridName { get; init; }

    /// <summary>
    /// Optional description of the grid purpose.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    /// <summary>
    /// Reference key identifying the data source or dataset contract.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("datasetKey")]
    public string? DatasetKey { get; init; }

    /// <summary>
    /// Version number of the grid definition. Defaults to 1.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("versionNo")]
    public int? VersionNo { get; init; }

    /// <summary>
    /// Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("status")]
    public string? Status { get; init; }

    /// <summary>
    /// Indicates whether the grid definition is active. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isActive")]
    public bool? IsActive { get; init; }

    /// <summary>
    /// Indicates whether pagination is enabled. Defaults to true.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("paginationEnabled")]
    public bool? PaginationEnabled { get; init; }

    /// <summary>
    /// Default number of rows per page. Must be greater than 0. Defaults to 25.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pageSizeDefault")]
    public int? PageSizeDefault { get; init; }

    /// <summary>
    /// Maximum allowed rows per page. Must be &gt;= pageSizeDefault. Defaults to 500.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pageSizeMax")]
    public int? PageSizeMax { get; init; }

    /// <summary>
    /// Row selection behavior. Must be single, multiple, or none.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowSelectionMode")]
    public string? RowSelectionMode { get; init; }

    /// <summary>
    /// Indicates whether default sorting is applied. Defaults to false.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("defaultSortEnabled")]
    public bool? DefaultSortEnabled { get; init; }

    /// <summary>
    /// Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("groupDisplayType")]
    public string? GroupDisplayType { get; init; }

    /// <summary>
    /// Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid and must not equal gridKey.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detailGridKey")]
    public string? DetailGridKey { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
