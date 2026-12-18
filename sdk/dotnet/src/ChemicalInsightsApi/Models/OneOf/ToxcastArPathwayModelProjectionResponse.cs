using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// ToxcastArPathwayModel row returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(ToxcastArPathwayModelProjectionResponseConverter))]
public record ToxcastArPathwayModelProjectionResponse
{
    private readonly Optional<ToxcastArPathwayModelDetailResponse> _toxcastArPathwayModelDetailResponseValue;

    private readonly Optional<ToxcastArPathwayModelNavigatorResponse> _toxcastArPathwayModelNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ToxcastArPathwayModelProjectionResponse(Optional<ToxcastArPathwayModelDetailResponse> toxcastArPathwayModelDetailResponseValue,
        Optional<ToxcastArPathwayModelNavigatorResponse> toxcastArPathwayModelNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _toxcastArPathwayModelDetailResponseValue = toxcastArPathwayModelDetailResponseValue;
        _toxcastArPathwayModelNavigatorResponseValue = toxcastArPathwayModelNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static ToxcastArPathwayModelProjectionResponse ToxcastArPathwayModelDetailResponse(ToxcastArPathwayModelDetailResponse value) =>
        new(Optional<ToxcastArPathwayModelDetailResponse>.Some(value), default, default);

    public static ToxcastArPathwayModelProjectionResponse ToxcastArPathwayModelNavigatorResponse(ToxcastArPathwayModelNavigatorResponse value) =>
        new(default, Optional<ToxcastArPathwayModelNavigatorResponse>.Some(value), default);

    internal static ToxcastArPathwayModelProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetToxcastArPathwayModelDetailResponse([NotNullWhen(true)] out ToxcastArPathwayModelDetailResponse? value) =>
        _toxcastArPathwayModelDetailResponseValue.TryGetValue(out value);

    public bool TryGetToxcastArPathwayModelNavigatorResponse([NotNullWhen(true)] out ToxcastArPathwayModelNavigatorResponse? value) =>
        _toxcastArPathwayModelNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ToxcastArPathwayModelProjectionResponse(ToxcastArPathwayModelDetailResponse value) =>
        ToxcastArPathwayModelDetailResponse(value);

    public static implicit operator ToxcastArPathwayModelProjectionResponse(ToxcastArPathwayModelNavigatorResponse value) =>
        ToxcastArPathwayModelNavigatorResponse(value);

    public TResult Match<TResult>(Func<ToxcastArPathwayModelDetailResponse, TResult> onToxcastArPathwayModelDetailResponse,
        Func<ToxcastArPathwayModelNavigatorResponse, TResult> onToxcastArPathwayModelNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetToxcastArPathwayModelDetailResponse(
                out var toxcastArPathwayModelDetailResponseValue) => onToxcastArPathwayModelDetailResponse(
                toxcastArPathwayModelDetailResponseValue),
            _ when TryGetToxcastArPathwayModelNavigatorResponse(
                out var toxcastArPathwayModelNavigatorResponseValue) => onToxcastArPathwayModelNavigatorResponse(
                toxcastArPathwayModelNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(ToxcastArPathwayModelProjectionResponse)} holds no value.")
        };

    public void Match(Action<ToxcastArPathwayModelDetailResponse> onToxcastArPathwayModelDetailResponse,
        Action<ToxcastArPathwayModelNavigatorResponse> onToxcastArPathwayModelNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetToxcastArPathwayModelDetailResponse(
            out var toxcastArPathwayModelDetailResponseValue)) onToxcastArPathwayModelDetailResponse(
            toxcastArPathwayModelDetailResponseValue);
        else if (TryGetToxcastArPathwayModelNavigatorResponse(
            out var toxcastArPathwayModelNavigatorResponseValue)) onToxcastArPathwayModelNavigatorResponse(
            toxcastArPathwayModelNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ToxcastArPathwayModelProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(ToxcastArPathwayModelProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetToxcastArPathwayModelDetailResponse(
                out var value) => other.TryGetToxcastArPathwayModelDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetToxcastArPathwayModelNavigatorResponse(
                out var value) => other.TryGetToxcastArPathwayModelNavigatorResponse(out var otherValue)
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

        if (TryGetToxcastArPathwayModelDetailResponse(out var toxcastArPathwayModelDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(toxcastArPathwayModelDetailResponseValue);
        }
        else if (TryGetToxcastArPathwayModelNavigatorResponse(out var toxcastArPathwayModelNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(toxcastArPathwayModelNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ToxcastArPathwayModelProjectionResponseConverter : JsonConverter<ToxcastArPathwayModelProjectionResponse>
{
    public override ToxcastArPathwayModelProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => ToxcastArPathwayModelProjectionResponse.ToxcastArPathwayModelDetailResponse(
                root.Deserialize<ToxcastArPathwayModelDetailResponse>(options)!),
            "cipher-toxcast-ar" => ToxcastArPathwayModelProjectionResponse.ToxcastArPathwayModelNavigatorResponse(
                root.Deserialize<ToxcastArPathwayModelNavigatorResponse>(options)!),
            _ => ToxcastArPathwayModelProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        ToxcastArPathwayModelProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetToxcastArPathwayModelDetailResponse(out var toxcastArPathwayModelDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, toxcastArPathwayModelDetailResponseValue, options);
        }
        else if (value.TryGetToxcastArPathwayModelNavigatorResponse(
            out var toxcastArPathwayModelNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, toxcastArPathwayModelNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(ToxcastArPathwayModelProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
