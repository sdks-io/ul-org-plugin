using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the bioactivity summary endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(BioactivitySummaryProjectionResponseConverter))]
public record BioactivitySummaryProjectionResponse
{
    private readonly Optional<BioactivitySummaryEntrySearchResponse> _bioactivitySummaryEntrySearchResponseValue;

    private readonly Optional<BioactivitySummaryNavigatorTaExecSumSearchResponse> _bioactivitySummaryNavigatorTaExecSumSearchResponseValue;

    private readonly Optional<BioactivitySummaryCipherAssaySummarySearchResponse> _bioactivitySummaryCipherAssaySummarySearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private BioactivitySummaryProjectionResponse(Optional<BioactivitySummaryEntrySearchResponse> bioactivitySummaryEntrySearchResponseValue,
        Optional<BioactivitySummaryNavigatorTaExecSumSearchResponse> bioactivitySummaryNavigatorTaExecSumSearchResponseValue,
        Optional<BioactivitySummaryCipherAssaySummarySearchResponse> bioactivitySummaryCipherAssaySummarySearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _bioactivitySummaryEntrySearchResponseValue = bioactivitySummaryEntrySearchResponseValue;
        _bioactivitySummaryNavigatorTaExecSumSearchResponseValue =
            bioactivitySummaryNavigatorTaExecSumSearchResponseValue;
        _bioactivitySummaryCipherAssaySummarySearchResponseValue =
            bioactivitySummaryCipherAssaySummarySearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static BioactivitySummaryProjectionResponse BioactivitySummaryEntrySearchResponse(BioactivitySummaryEntrySearchResponse value) =>
        new(Optional<BioactivitySummaryEntrySearchResponse>.Some(value), default, default, default);

    public static BioactivitySummaryProjectionResponse BioactivitySummaryNavigatorTaExecSumSearchResponse(BioactivitySummaryNavigatorTaExecSumSearchResponse value) =>
        new(default, Optional<BioactivitySummaryNavigatorTaExecSumSearchResponse>.Some(value), default, default);

    public static BioactivitySummaryProjectionResponse BioactivitySummaryCipherAssaySummarySearchResponse(BioactivitySummaryCipherAssaySummarySearchResponse value) =>
        new(default, default, Optional<BioactivitySummaryCipherAssaySummarySearchResponse>.Some(value), default);

    internal static BioactivitySummaryProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetBioactivitySummaryEntrySearchResponse([NotNullWhen(true)] out BioactivitySummaryEntrySearchResponse? value) =>
        _bioactivitySummaryEntrySearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse([NotNullWhen(true)] out BioactivitySummaryNavigatorTaExecSumSearchResponse? value) =>
        _bioactivitySummaryNavigatorTaExecSumSearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivitySummaryCipherAssaySummarySearchResponse([NotNullWhen(true)] out BioactivitySummaryCipherAssaySummarySearchResponse? value) =>
        _bioactivitySummaryCipherAssaySummarySearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator BioactivitySummaryProjectionResponse(BioactivitySummaryEntrySearchResponse value) =>
        BioactivitySummaryEntrySearchResponse(value);

    public static implicit operator BioactivitySummaryProjectionResponse(BioactivitySummaryNavigatorTaExecSumSearchResponse value) =>
        BioactivitySummaryNavigatorTaExecSumSearchResponse(value);

    public static implicit operator BioactivitySummaryProjectionResponse(BioactivitySummaryCipherAssaySummarySearchResponse value) =>
        BioactivitySummaryCipherAssaySummarySearchResponse(value);

    public TResult Match<TResult>(Func<BioactivitySummaryEntrySearchResponse, TResult> onBioactivitySummaryEntrySearchResponse,
        Func<BioactivitySummaryNavigatorTaExecSumSearchResponse, TResult> onBioactivitySummaryNavigatorTaExecSumSearchResponse,
        Func<BioactivitySummaryCipherAssaySummarySearchResponse, TResult> onBioactivitySummaryCipherAssaySummarySearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetBioactivitySummaryEntrySearchResponse(
                out var bioactivitySummaryEntrySearchResponseValue) => onBioactivitySummaryEntrySearchResponse(
                bioactivitySummaryEntrySearchResponseValue),
            _ when TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(
                out var bioactivitySummaryNavigatorTaExecSumSearchResponseValue) => onBioactivitySummaryNavigatorTaExecSumSearchResponse(
                bioactivitySummaryNavigatorTaExecSumSearchResponseValue),
            _ when TryGetBioactivitySummaryCipherAssaySummarySearchResponse(
                out var bioactivitySummaryCipherAssaySummarySearchResponseValue) => onBioactivitySummaryCipherAssaySummarySearchResponse(
                bioactivitySummaryCipherAssaySummarySearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(BioactivitySummaryProjectionResponse)} holds no value.")
        };

    public void Match(Action<BioactivitySummaryEntrySearchResponse> onBioactivitySummaryEntrySearchResponse,
        Action<BioactivitySummaryNavigatorTaExecSumSearchResponse> onBioactivitySummaryNavigatorTaExecSumSearchResponse,
        Action<BioactivitySummaryCipherAssaySummarySearchResponse> onBioactivitySummaryCipherAssaySummarySearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetBioactivitySummaryEntrySearchResponse(
            out var bioactivitySummaryEntrySearchResponseValue)) onBioactivitySummaryEntrySearchResponse(
            bioactivitySummaryEntrySearchResponseValue);
        else if (TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(
            out var bioactivitySummaryNavigatorTaExecSumSearchResponseValue)) onBioactivitySummaryNavigatorTaExecSumSearchResponse(
            bioactivitySummaryNavigatorTaExecSumSearchResponseValue);
        else if (TryGetBioactivitySummaryCipherAssaySummarySearchResponse(
            out var bioactivitySummaryCipherAssaySummarySearchResponseValue)) onBioactivitySummaryCipherAssaySummarySearchResponse(
            bioactivitySummaryCipherAssaySummarySearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(BioactivitySummaryProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(BioactivitySummaryProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetBioactivitySummaryEntrySearchResponse(
                out var value) => other.TryGetBioactivitySummaryEntrySearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(
                out var value) => other.TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivitySummaryCipherAssaySummarySearchResponse(
                out var value) => other.TryGetBioactivitySummaryCipherAssaySummarySearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetUnknown(out var value) => other.TryGetUnknown(out var otherValue)
                && value.ValueEquals(otherValue),
            _ => false
        };
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);

        if (TryGetBioactivitySummaryEntrySearchResponse(out var bioactivitySummaryEntrySearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(bioactivitySummaryEntrySearchResponseValue);
        }
        else if (TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(
            out var bioactivitySummaryNavigatorTaExecSumSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(bioactivitySummaryNavigatorTaExecSumSearchResponseValue);
        }
        else if (TryGetBioactivitySummaryCipherAssaySummarySearchResponse(
            out var bioactivitySummaryCipherAssaySummarySearchResponseValue))
        {
            hash.Add(2);
            hash.AddValue(bioactivitySummaryCipherAssaySummarySearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class BioactivitySummaryProjectionResponseConverter : JsonConverter<BioactivitySummaryProjectionResponse>
{
    public override BioactivitySummaryProjectionResponse Read(ref Utf8JsonReader reader,
        Type typeToConvert,
        JsonSerializerOptions options)
    {
        using var doc = JsonDocument.ParseValue(ref reader);
        var root = doc.RootElement;
        if (!root.TryGetProperty("projection", out var typeProperty) || typeProperty.ValueKind != JsonValueKind.String)
        {
            throw new JsonException("Missing or non-string 'projection' discriminator field");
        }
        return typeProperty.GetString() switch
        {
            "detail" => BioactivitySummaryProjectionResponse.BioactivitySummaryEntrySearchResponse(
                root.Deserialize<BioactivitySummaryEntrySearchResponse>(options)!),
            "cipher-ta-exec-sum" => BioactivitySummaryProjectionResponse.BioactivitySummaryNavigatorTaExecSumSearchResponse(
                root.Deserialize<BioactivitySummaryNavigatorTaExecSumSearchResponse>(options)!),
            "cipher-assay-summary" => BioactivitySummaryProjectionResponse.BioactivitySummaryCipherAssaySummarySearchResponse(
                root.Deserialize<BioactivitySummaryCipherAssaySummarySearchResponse>(options)!),
            _ => BioactivitySummaryProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        BioactivitySummaryProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetBioactivitySummaryEntrySearchResponse(out var bioactivitySummaryEntrySearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivitySummaryEntrySearchResponseValue, options);
        }
        else if (value.TryGetBioactivitySummaryNavigatorTaExecSumSearchResponse(
            out var bioactivitySummaryNavigatorTaExecSumSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivitySummaryNavigatorTaExecSumSearchResponseValue, options);
        }
        else if (value.TryGetBioactivitySummaryCipherAssaySummarySearchResponse(
            out var bioactivitySummaryCipherAssaySummarySearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivitySummaryCipherAssaySummarySearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(BioactivitySummaryProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
