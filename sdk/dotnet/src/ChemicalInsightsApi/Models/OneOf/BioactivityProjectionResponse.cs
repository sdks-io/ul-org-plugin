using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the bioactivity endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(BioactivityProjectionResponseConverter))]
public record BioactivityProjectionResponse
{
    private readonly Optional<BioactivitySearchResponse> _bioactivitySearchResponseValue;

    private readonly Optional<BioactivityNavigatorPotencyDetailsSearchResponse> _bioactivityNavigatorPotencyDetailsSearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private BioactivityProjectionResponse(Optional<BioactivitySearchResponse> bioactivitySearchResponseValue,
        Optional<BioactivityNavigatorPotencyDetailsSearchResponse> bioactivityNavigatorPotencyDetailsSearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _bioactivitySearchResponseValue = bioactivitySearchResponseValue;
        _bioactivityNavigatorPotencyDetailsSearchResponseValue = bioactivityNavigatorPotencyDetailsSearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static BioactivityProjectionResponse BioactivitySearchResponse(BioactivitySearchResponse value) =>
        new(Optional<BioactivitySearchResponse>.Some(value), default, default);

    public static BioactivityProjectionResponse BioactivityNavigatorPotencyDetailsSearchResponse(BioactivityNavigatorPotencyDetailsSearchResponse value) =>
        new(default, Optional<BioactivityNavigatorPotencyDetailsSearchResponse>.Some(value), default);

    internal static BioactivityProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetBioactivitySearchResponse([NotNullWhen(true)] out BioactivitySearchResponse? value) =>
        _bioactivitySearchResponseValue.TryGetValue(out value);

    public bool TryGetBioactivityNavigatorPotencyDetailsSearchResponse([NotNullWhen(true)] out BioactivityNavigatorPotencyDetailsSearchResponse? value) =>
        _bioactivityNavigatorPotencyDetailsSearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator BioactivityProjectionResponse(BioactivitySearchResponse value) =>
        BioactivitySearchResponse(value);

    public static implicit operator BioactivityProjectionResponse(BioactivityNavigatorPotencyDetailsSearchResponse value) =>
        BioactivityNavigatorPotencyDetailsSearchResponse(value);

    public TResult Match<TResult>(Func<BioactivitySearchResponse, TResult> onBioactivitySearchResponse,
        Func<BioactivityNavigatorPotencyDetailsSearchResponse, TResult> onBioactivityNavigatorPotencyDetailsSearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetBioactivitySearchResponse(
                out var bioactivitySearchResponseValue) => onBioactivitySearchResponse(bioactivitySearchResponseValue),
            _ when TryGetBioactivityNavigatorPotencyDetailsSearchResponse(
                out var bioactivityNavigatorPotencyDetailsSearchResponseValue) => onBioactivityNavigatorPotencyDetailsSearchResponse(
                bioactivityNavigatorPotencyDetailsSearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(BioactivityProjectionResponse)} holds no value.")
        };

    public void Match(Action<BioactivitySearchResponse> onBioactivitySearchResponse,
        Action<BioactivityNavigatorPotencyDetailsSearchResponse> onBioactivityNavigatorPotencyDetailsSearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetBioactivitySearchResponse(out var bioactivitySearchResponseValue)) onBioactivitySearchResponse(
            bioactivitySearchResponseValue);
        else if (TryGetBioactivityNavigatorPotencyDetailsSearchResponse(
            out var bioactivityNavigatorPotencyDetailsSearchResponseValue)) onBioactivityNavigatorPotencyDetailsSearchResponse(
            bioactivityNavigatorPotencyDetailsSearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(BioactivityProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(BioactivityProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetBioactivitySearchResponse(out var value) => other.TryGetBioactivitySearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetBioactivityNavigatorPotencyDetailsSearchResponse(
                out var value) => other.TryGetBioactivityNavigatorPotencyDetailsSearchResponse(out var otherValue)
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

        if (TryGetBioactivitySearchResponse(out var bioactivitySearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(bioactivitySearchResponseValue);
        }
        else if (TryGetBioactivityNavigatorPotencyDetailsSearchResponse(
            out var bioactivityNavigatorPotencyDetailsSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(bioactivityNavigatorPotencyDetailsSearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class BioactivityProjectionResponseConverter : JsonConverter<BioactivityProjectionResponse>
{
    public override BioactivityProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => BioactivityProjectionResponse.BioactivitySearchResponse(
                root.Deserialize<BioactivitySearchResponse>(options)!),
            "cipher-potency-details" => BioactivityProjectionResponse.BioactivityNavigatorPotencyDetailsSearchResponse(
                root.Deserialize<BioactivityNavigatorPotencyDetailsSearchResponse>(options)!),
            _ => BioactivityProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        BioactivityProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetBioactivitySearchResponse(out var bioactivitySearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivitySearchResponseValue, options);
        }
        else if (value.TryGetBioactivityNavigatorPotencyDetailsSearchResponse(
            out var bioactivityNavigatorPotencyDetailsSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, bioactivityNavigatorPotencyDetailsSearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(BioactivityProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
