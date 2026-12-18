using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Core.Validation;
using ChemicalInsightsApi.Core.Validation.Attributes;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// RFC 9457 problem details returned for every error response, with media type application/problem+json. Additional members may be added in the future.
/// </summary>
public record ProblemDetailError
{
    /// <summary>
    /// URI reference identifying the problem type.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("type")]
    [Format(FormatKind.Uri)]
    public string? Type { get; init; }

    /// <summary>
    /// Short, human-readable summary of the problem type.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("title")]
    public string? Title { get; init; }

    /// <summary>
    /// HTTP status code of the response.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("status")]
    public int? Status { get; init; }

    /// <summary>
    /// Human-readable explanation specific to this occurrence of the problem.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detail")]
    public string? Detail { get; init; }

    /// <summary>
    /// URI reference identifying the request that caused the problem.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("instance")]
    [Format(FormatKind.Uri)]
    public string? Instance { get; init; }

    /// <summary>
    /// Stable machine-readable error code.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("errorCode")]
    public ErrorCode? ErrorCode { get; init; }

    /// <summary>
    /// Rejected input value; present on projection errors.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invalidValue")]
    public string? InvalidValue { get; init; }

    /// <summary>
    /// Accepted values for the rejected input; present on projection errors.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("allowedValues")]
    public IReadOnlyList<string>? AllowedValues { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(ProblemDetailError? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Type.ValueEquals(other.Type)
            && Title.ValueEquals(other.Title)
            && Status.ValueEquals(other.Status)
            && Detail.ValueEquals(other.Detail)
            && Instance.ValueEquals(other.Instance)
            && ErrorCode.ValueEquals(other.ErrorCode)
            && InvalidValue.ValueEquals(other.InvalidValue)
            && AllowedValues.ValueEquals(other.AllowedValues)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Type);
        hash.AddValue(Title);
        hash.AddValue(Status);
        hash.AddValue(Detail);
        hash.AddValue(Instance);
        hash.AddValue(ErrorCode);
        hash.AddValue(InvalidValue);
        hash.AddValue(AllowedValues);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
