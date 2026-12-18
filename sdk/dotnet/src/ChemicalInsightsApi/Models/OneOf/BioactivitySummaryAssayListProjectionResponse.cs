using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the bioactivity summary by assay list endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(BioactivitySummaryAssayListProjectionResponseConverter))]
public record BioactivitySummaryAssayListProjectionResponse
{
    private readonly Optional<BioactivitySummaryAssayListSearchResponse> _bioactivitySummaryAssayListSearchResponseValue;

    private readonly Optional<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse> _bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue;

    private readonly Optional<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse> _bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private BioactivitySummaryAssayListProjectionResponse(Optional<BioactivitySummaryAssayListSearchResponse> bioactivitySummaryAssayListSearchResponseValue,
        Optional<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse> bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue,
        Optional<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse> bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _bioactivitySummaryAssayListSearchResponseValue = bioactivitySummaryAssayListSearchResponseValue;
        _bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue =
            bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue;
        _bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue =
            bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static BioactivitySummaryAssayListProjectionResponse BioactivitySummaryAssayListSearchResponse(BioactivitySummaryAssayListSearchResponse value) =>
        new(Optional<BioactivitySummaryAssayListSearchResponse>.Some(value), default, default, default);

    public static BioactivitySummaryAssayListProjectionResponse BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse value) =>
        new(
            default,
            Optional<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse>.Some(value),
            default,
            default);

    public static BioactivitySummaryAssayListProjectionResponse BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse value) =>
        new(
            default,
            default,
            Optional<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse>.Some(value),
            default);

    internal static BioactivitySummaryAssayListProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetBioactivitySummaryAssayListSearchResponse([NotNullWhen(true)] out BioactivitySummaryAssayListSearchResponse? value) =>
        _bioactivitySummaryAssayListSearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse([NotNullWhen(true)] out BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse? value) =>
        _bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse([NotNullWhen(true)] out BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse? value) =>
        _bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator BioactivitySummaryAssayListProjectionResponse(BioactivitySummaryAssayListSearchResponse value) =>
        BioactivitySummaryAssayListSearchResponse(value);

    public static implicit operator BioactivitySummaryAssayListProjectionResponse(BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse value) =>
        BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(value);

    public static implicit operator BioactivitySummaryAssayListProjectionResponse(BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse value) =>
        BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(value);

    public TResult Match<TResult>(Func<BioactivitySummaryAssayListSearchResponse, TResult> onBioactivitySummaryAssayListSearchResponse,
        Func<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse, TResult> onBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse,
        Func<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse, TResult> onBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetBioactivitySummaryAssayListSearchResponse(
                out var bioactivitySummaryAssayListSearchResponseValue) => onBioactivitySummaryAssayListSearchResponse(
                bioactivitySummaryAssayListSearchResponseValue),
            _ when TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
                out var bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue) => onBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
                bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue),
            _ when TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
                out var bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue) => onBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
                bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(BioactivitySummaryAssayListProjectionResponse)} holds no value.")
        };

    public void Match(Action<BioactivitySummaryAssayListSearchResponse> onBioactivitySummaryAssayListSearchResponse,
        Action<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse> onBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse,
        Action<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse> onBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetBioactivitySummaryAssayListSearchResponse(
            out var bioactivitySummaryAssayListSearchResponseValue)) onBioactivitySummaryAssayListSearchResponse(
            bioactivitySummaryAssayListSearchResponseValue);
        else if (TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue)) onBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
            bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue);
        else if (TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue)) onBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
            bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException(
            $"{nameof(BioactivitySummaryAssayListProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(BioactivitySummaryAssayListProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetBioactivitySummaryAssayListSearchResponse(
                out var value) => other.TryGetBioactivitySummaryAssayListSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
                out var value) => other.TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
                out var value) => other.TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
                    out var otherValue)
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

        if (TryGetBioactivitySummaryAssayListSearchResponse(out var bioactivitySummaryAssayListSearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(bioactivitySummaryAssayListSearchResponseValue);
        }
        else if (TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue);
        }
        else if (TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue))
        {
            hash.Add(2);
            hash.AddValue(bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class BioactivitySummaryAssayListProjectionResponseConverter : JsonConverter<BioactivitySummaryAssayListProjectionResponse>
{
    public override BioactivitySummaryAssayListProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => BioactivitySummaryAssayListProjectionResponse.BioactivitySummaryAssayListSearchResponse(
                root.Deserialize<BioactivitySummaryAssayListSearchResponse>(options)!),
            "cipher-lst-cov-histo" => BioactivitySummaryAssayListProjectionResponse.BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
                root.Deserialize<BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse>(options)!),
            "cipher-lst-active-histo" => BioactivitySummaryAssayListProjectionResponse.BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
                root.Deserialize<BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse>(options)!),
            _ => BioactivitySummaryAssayListProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        BioactivitySummaryAssayListProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetBioactivitySummaryAssayListSearchResponse(
            out var bioactivitySummaryAssayListSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivitySummaryAssayListSearchResponseValue, options);
        }
        else if (value.TryGetBioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue))
        {
            JsonSerializer.Serialize(
                writer,
                bioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseValue,
                options);
        }
        else if (value.TryGetBioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse(
            out var bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue))
        {
            JsonSerializer.Serialize(
                writer,
                bioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponseValue,
                options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(BioactivitySummaryAssayListProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
