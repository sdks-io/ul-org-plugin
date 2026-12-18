using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Chemical identifier synonym row (synonyms projection)
/// </summary>
public record ChemicalIdentifierSynonymsResponse
{
    /// <summary>
    /// Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("typeName")]
    public string? TypeName { get; init; }

    /// <summary>
    /// Description of identifier type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("typeDescription")]
    public string? TypeDescription { get; init; }

    /// <summary>
    /// Chemical identifier value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("value")]
    public string? Value { get; init; }

    /// <summary>
    /// The substituted URL for this identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("url")]
    public string? Url { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "synonyms";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
