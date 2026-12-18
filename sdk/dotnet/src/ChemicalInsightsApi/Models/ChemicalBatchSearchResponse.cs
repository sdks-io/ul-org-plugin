using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// One row of a batch chemical search, one per submitted input value; unmatched inputs carry suggestions and a no-match message
/// </summary>
public record ChemicalBatchSearchResponse
{
    /// <summary>
    /// Data Platform surrogate key of the matched search row
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("id")]
    public long? Id { get; init; }

    /// <summary>
    /// Formatted checksum string ID for chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cichemId")]
    public string? CichemId { get; init; }

    /// <summary>
    /// CAS Registry Number of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("casrn")]
    public string? Casrn { get; init; }

    /// <summary>
    /// SMILES representation of the compound
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("smiles")]
    public string? Smiles { get; init; }

    /// <summary>
    /// Preferred name of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("preferredName")]
    public string? PreferredName { get; init; }

    /// <summary>
    /// Category of the searchable name or identifier the value belongs to; null for unmatched rows
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("searchName")]
    public string? SearchName { get; init; }

    /// <summary>
    /// Searchable name or identifier value that matched the input; null for unmatched rows
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("searchValue")]
    public string? SearchValue { get; init; }

    /// <summary>
    /// Whether this nonblank cichemId was already returned earlier in this batch
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isDuplicate")]
    public bool? IsDuplicate { get; init; }

    /// <summary>
    /// Existing no-match messages joined by a space; empty for matched rows
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("searchMsg")]
    public string? SearchMsg { get; init; }

    /// <summary>
    /// Suggestions for unmatched input; empty for matched rows
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("suggestions")]
    public IReadOnlyList<string>? Suggestions { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(ChemicalBatchSearchResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && CichemId.ValueEquals(other.CichemId)
            && Casrn.ValueEquals(other.Casrn)
            && Smiles.ValueEquals(other.Smiles)
            && PreferredName.ValueEquals(other.PreferredName)
            && SearchName.ValueEquals(other.SearchName)
            && SearchValue.ValueEquals(other.SearchValue)
            && IsDuplicate.ValueEquals(other.IsDuplicate)
            && SearchMsg.ValueEquals(other.SearchMsg)
            && Suggestions.ValueEquals(other.Suggestions)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Id);
        hash.AddValue(CichemId);
        hash.AddValue(Casrn);
        hash.AddValue(Smiles);
        hash.AddValue(PreferredName);
        hash.AddValue(SearchName);
        hash.AddValue(SearchValue);
        hash.AddValue(IsDuplicate);
        hash.AddValue(SearchMsg);
        hash.AddValue(Suggestions);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
