using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Chemical search row from dp.dp_chemical_search (standard projection)
/// </summary>
public record ChemicalSearchStandardResponse
{
    /// <summary>
    /// Data Platform surrogate key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Formatted checksum string ID for chemical
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// CAS Registry Number of the chemical
    /// </summary>
    [JsonPropertyName("casrn")]
    public required string Casrn
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// SMILES representation of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("smiles")]
    public string? Smiles { get; init; }

    /// <summary>
    /// Preferred name of the chemical
    /// </summary>
    [JsonPropertyName("preferredName")]
    public required string PreferredName
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Category of the searchable name or identifier the value belongs to (search_name)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("searchName")]
    public string? SearchName { get; init; }

    /// <summary>
    /// Searchable name or identifier value (search_value) that matched the input
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("searchValue")]
    public string? SearchValue { get; init; }

    /// <summary>
    /// Match ranking of the search value (lower ranks first)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rank")]
    public long? Rank { get; init; }

    /// <summary>
    /// Whether a structure image is available for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hasStructureImage")]
    public bool? HasStructureImage { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
