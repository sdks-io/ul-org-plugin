using System;
using System.Collections.Generic;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// UI grid configuration including grid metadata and ordered column definitions.
/// </summary>
public record GridConfigResponse
{
    /// <summary>
    /// Primary key for the grid.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("gridId")]
    public long? GridId { get; init; }

    /// <summary>
    /// Unique logical identifier for the grid used by frontend and APIs.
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
    /// Version number of the grid definition.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("versionNo")]
    public int? VersionNo { get; init; }

    /// <summary>
    /// Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("status")]
    public string? Status { get; init; }

    /// <summary>
    /// Indicates whether the grid definition is active.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isActive")]
    public bool? IsActive { get; init; }

    /// <summary>
    /// Indicates whether pagination is enabled.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("paginationEnabled")]
    public bool? PaginationEnabled { get; init; }

    /// <summary>
    /// Default number of rows per page.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pageSizeDefault")]
    public int? PageSizeDefault { get; init; }

    /// <summary>
    /// Maximum allowed number of rows per page.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pageSizeMax")]
    public int? PageSizeMax { get; init; }

    /// <summary>
    /// Row selection behavior (single, multiple, none).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rowSelectionMode")]
    public string? RowSelectionMode { get; init; }

    /// <summary>
    /// Indicates if default sorting is applied.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("defaultSortEnabled")]
    public bool? DefaultSortEnabled { get; init; }

    /// <summary>
    /// Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("groupDisplayType")]
    public string? GroupDisplayType { get; init; }

    /// <summary>
    /// Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detailGridKey")]
    public string? DetailGridKey { get; init; }

    /// <summary>
    /// Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one level deep only. (Recursive: same shape as <c>GridConfigResponse</c>.)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detailGrid")]
    public IReadOnlyDictionary<string, JsonElement>? DetailGrid
    {
        get;
        init => field = value?.ToOrdinalDictionary();
    }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("columns")]
    public IReadOnlyList<GridColumnConfigResponse>? Columns { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(GridConfigResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return GridId.ValueEquals(other.GridId)
            && GridKey.ValueEquals(other.GridKey)
            && GridName.ValueEquals(other.GridName)
            && Description.ValueEquals(other.Description)
            && DatasetKey.ValueEquals(other.DatasetKey)
            && VersionNo.ValueEquals(other.VersionNo)
            && Status.ValueEquals(other.Status)
            && IsActive.ValueEquals(other.IsActive)
            && PaginationEnabled.ValueEquals(other.PaginationEnabled)
            && PageSizeDefault.ValueEquals(other.PageSizeDefault)
            && PageSizeMax.ValueEquals(other.PageSizeMax)
            && RowSelectionMode.ValueEquals(other.RowSelectionMode)
            && DefaultSortEnabled.ValueEquals(other.DefaultSortEnabled)
            && GroupDisplayType.ValueEquals(other.GroupDisplayType)
            && DetailGridKey.ValueEquals(other.DetailGridKey)
            && DetailGrid.ValueEquals(other.DetailGrid)
            && Columns.ValueEquals(other.Columns)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(GridId);
        hash.AddValue(GridKey);
        hash.AddValue(GridName);
        hash.AddValue(Description);
        hash.AddValue(DatasetKey);
        hash.AddValue(VersionNo);
        hash.AddValue(Status);
        hash.AddValue(IsActive);
        hash.AddValue(PaginationEnabled);
        hash.AddValue(PageSizeDefault);
        hash.AddValue(PageSizeMax);
        hash.AddValue(RowSelectionMode);
        hash.AddValue(DefaultSortEnabled);
        hash.AddValue(GroupDisplayType);
        hash.AddValue(DetailGridKey);
        hash.AddValue(DetailGrid);
        hash.AddValue(Columns);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
