using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the bioactivity by assay list endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(BioactivityAssayListProjectionResponseConverter))]
public record BioactivityAssayListProjectionResponse
{
    private readonly Optional<BioactivityAssayListSearchResponse> _bioactivityAssayListSearchResponseValue;

    private readonly Optional<BioactivityAssayListNavigatorPotencyAssayListSearchResponse> _bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue;

    private readonly Optional<BioactivityAssayListNavigatorPotencyTissueSearchResponse> _bioactivityAssayListNavigatorPotencyTissueSearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private BioactivityAssayListProjectionResponse(Optional<BioactivityAssayListSearchResponse> bioactivityAssayListSearchResponseValue,
        Optional<BioactivityAssayListNavigatorPotencyAssayListSearchResponse> bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue,
        Optional<BioactivityAssayListNavigatorPotencyTissueSearchResponse> bioactivityAssayListNavigatorPotencyTissueSearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _bioactivityAssayListSearchResponseValue = bioactivityAssayListSearchResponseValue;
        _bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue =
            bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue;
        _bioactivityAssayListNavigatorPotencyTissueSearchResponseValue =
            bioactivityAssayListNavigatorPotencyTissueSearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static BioactivityAssayListProjectionResponse BioactivityAssayListSearchResponse(BioactivityAssayListSearchResponse value) =>
        new(Optional<BioactivityAssayListSearchResponse>.Some(value), default, default, default);

    public static BioactivityAssayListProjectionResponse BioactivityAssayListNavigatorPotencyAssayListSearchResponse(BioactivityAssayListNavigatorPotencyAssayListSearchResponse value) =>
        new(
            default,
            Optional<BioactivityAssayListNavigatorPotencyAssayListSearchResponse>.Some(value),
            default,
            default);

    public static BioactivityAssayListProjectionResponse BioactivityAssayListNavigatorPotencyTissueSearchResponse(BioactivityAssayListNavigatorPotencyTissueSearchResponse value) =>
        new(default, default, Optional<BioactivityAssayListNavigatorPotencyTissueSearchResponse>.Some(value), default);

    internal static BioactivityAssayListProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetBioactivityAssayListSearchResponse([NotNullWhen(true)] out BioactivityAssayListSearchResponse? value) =>
        _bioactivityAssayListSearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse([NotNullWhen(true)] out BioactivityAssayListNavigatorPotencyAssayListSearchResponse? value) =>
        _bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse([NotNullWhen(true)] out BioactivityAssayListNavigatorPotencyTissueSearchResponse? value) =>
        _bioactivityAssayListNavigatorPotencyTissueSearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator BioactivityAssayListProjectionResponse(BioactivityAssayListSearchResponse value) =>
        BioactivityAssayListSearchResponse(value);

    public static implicit operator BioactivityAssayListProjectionResponse(BioactivityAssayListNavigatorPotencyAssayListSearchResponse value) =>
        BioactivityAssayListNavigatorPotencyAssayListSearchResponse(value);

    public static implicit operator BioactivityAssayListProjectionResponse(BioactivityAssayListNavigatorPotencyTissueSearchResponse value) =>
        BioactivityAssayListNavigatorPotencyTissueSearchResponse(value);

    public TResult Match<TResult>(Func<BioactivityAssayListSearchResponse, TResult> onBioactivityAssayListSearchResponse,
        Func<BioactivityAssayListNavigatorPotencyAssayListSearchResponse, TResult> onBioactivityAssayListNavigatorPotencyAssayListSearchResponse,
        Func<BioactivityAssayListNavigatorPotencyTissueSearchResponse, TResult> onBioactivityAssayListNavigatorPotencyTissueSearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetBioactivityAssayListSearchResponse(
                out var bioactivityAssayListSearchResponseValue) => onBioactivityAssayListSearchResponse(
                bioactivityAssayListSearchResponseValue),
            _ when TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
                out var bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue) => onBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
                bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue),
            _ when TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
                out var bioactivityAssayListNavigatorPotencyTissueSearchResponseValue) => onBioactivityAssayListNavigatorPotencyTissueSearchResponse(
                bioactivityAssayListNavigatorPotencyTissueSearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(BioactivityAssayListProjectionResponse)} holds no value.")
        };

    public void Match(Action<BioactivityAssayListSearchResponse> onBioactivityAssayListSearchResponse,
        Action<BioactivityAssayListNavigatorPotencyAssayListSearchResponse> onBioactivityAssayListNavigatorPotencyAssayListSearchResponse,
        Action<BioactivityAssayListNavigatorPotencyTissueSearchResponse> onBioactivityAssayListNavigatorPotencyTissueSearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetBioactivityAssayListSearchResponse(
            out var bioactivityAssayListSearchResponseValue)) onBioactivityAssayListSearchResponse(
            bioactivityAssayListSearchResponseValue);
        else if (TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
            out var bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue)) onBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
            bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue);
        else if (TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
            out var bioactivityAssayListNavigatorPotencyTissueSearchResponseValue)) onBioactivityAssayListNavigatorPotencyTissueSearchResponse(
            bioactivityAssayListNavigatorPotencyTissueSearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(BioactivityAssayListProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(BioactivityAssayListProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetBioactivityAssayListSearchResponse(
                out var value) => other.TryGetBioactivityAssayListSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
                out var value) => other.TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
                out var value) => other.TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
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

        if (TryGetBioactivityAssayListSearchResponse(out var bioactivityAssayListSearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(bioactivityAssayListSearchResponseValue);
        }
        else if (TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
            out var bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue);
        }
        else if (TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
            out var bioactivityAssayListNavigatorPotencyTissueSearchResponseValue))
        {
            hash.Add(2);
            hash.AddValue(bioactivityAssayListNavigatorPotencyTissueSearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class BioactivityAssayListProjectionResponseConverter : JsonConverter<BioactivityAssayListProjectionResponse>
{
    public override BioactivityAssayListProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => BioactivityAssayListProjectionResponse.BioactivityAssayListSearchResponse(
                root.Deserialize<BioactivityAssayListSearchResponse>(options)!),
            "cipher-potency-assay-list" => BioactivityAssayListProjectionResponse.BioactivityAssayListNavigatorPotencyAssayListSearchResponse(
                root.Deserialize<BioactivityAssayListNavigatorPotencyAssayListSearchResponse>(options)!),
            "cipher-potency-tissue" => BioactivityAssayListProjectionResponse.BioactivityAssayListNavigatorPotencyTissueSearchResponse(
                root.Deserialize<BioactivityAssayListNavigatorPotencyTissueSearchResponse>(options)!),
            _ => BioactivityAssayListProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        BioactivityAssayListProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetBioactivityAssayListSearchResponse(out var bioactivityAssayListSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivityAssayListSearchResponseValue, options);
        }
        else if (value.TryGetBioactivityAssayListNavigatorPotencyAssayListSearchResponse(
            out var bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivityAssayListNavigatorPotencyAssayListSearchResponseValue, options);
        }
        else if (value.TryGetBioactivityAssayListNavigatorPotencyTissueSearchResponse(
            out var bioactivityAssayListNavigatorPotencyTissueSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivityAssayListNavigatorPotencyTissueSearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(BioactivityAssayListProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
