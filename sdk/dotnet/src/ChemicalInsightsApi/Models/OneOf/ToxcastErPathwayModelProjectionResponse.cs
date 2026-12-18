using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// ToxcastErPathwayModel row returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(ToxcastErPathwayModelProjectionResponseConverter))]
public record ToxcastErPathwayModelProjectionResponse
{
    private readonly Optional<ToxcastErPathwayModelDetailResponse> _toxcastErPathwayModelDetailResponseValue;

    private readonly Optional<ToxcastErPathwayModelNavigatorResponse> _toxcastErPathwayModelNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ToxcastErPathwayModelProjectionResponse(Optional<ToxcastErPathwayModelDetailResponse> toxcastErPathwayModelDetailResponseValue,
        Optional<ToxcastErPathwayModelNavigatorResponse> toxcastErPathwayModelNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _toxcastErPathwayModelDetailResponseValue = toxcastErPathwayModelDetailResponseValue;
        _toxcastErPathwayModelNavigatorResponseValue = toxcastErPathwayModelNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static ToxcastErPathwayModelProjectionResponse ToxcastErPathwayModelDetailResponse(ToxcastErPathwayModelDetailResponse value) =>
        new(Optional<ToxcastErPathwayModelDetailResponse>.Some(value), default, default);

    public static ToxcastErPathwayModelProjectionResponse ToxcastErPathwayModelNavigatorResponse(ToxcastErPathwayModelNavigatorResponse value) =>
        new(default, Optional<ToxcastErPathwayModelNavigatorResponse>.Some(value), default);

    internal static ToxcastErPathwayModelProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetToxcastErPathwayModelDetailResponse([NotNullWhen(true)] out ToxcastErPathwayModelDetailResponse? value) =>
        _toxcastErPathwayModelDetailResponseValue.TryGetValue(out value);

    public bool TryGetToxcastErPathwayModelNavigatorResponse([NotNullWhen(true)] out ToxcastErPathwayModelNavigatorResponse? value) =>
        _toxcastErPathwayModelNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ToxcastErPathwayModelProjectionResponse(ToxcastErPathwayModelDetailResponse value) =>
        ToxcastErPathwayModelDetailResponse(value);

    public static implicit operator ToxcastErPathwayModelProjectionResponse(ToxcastErPathwayModelNavigatorResponse value) =>
        ToxcastErPathwayModelNavigatorResponse(value);

    public TResult Match<TResult>(Func<ToxcastErPathwayModelDetailResponse, TResult> onToxcastErPathwayModelDetailResponse,
        Func<ToxcastErPathwayModelNavigatorResponse, TResult> onToxcastErPathwayModelNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetToxcastErPathwayModelDetailResponse(
                out var toxcastErPathwayModelDetailResponseValue) => onToxcastErPathwayModelDetailResponse(
                toxcastErPathwayModelDetailResponseValue),
            _ when TryGetToxcastErPathwayModelNavigatorResponse(
                out var toxcastErPathwayModelNavigatorResponseValue) => onToxcastErPathwayModelNavigatorResponse(
                toxcastErPathwayModelNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(ToxcastErPathwayModelProjectionResponse)} holds no value.")
        };

    public void Match(Action<ToxcastErPathwayModelDetailResponse> onToxcastErPathwayModelDetailResponse,
        Action<ToxcastErPathwayModelNavigatorResponse> onToxcastErPathwayModelNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetToxcastErPathwayModelDetailResponse(
            out var toxcastErPathwayModelDetailResponseValue)) onToxcastErPathwayModelDetailResponse(
            toxcastErPathwayModelDetailResponseValue);
        else if (TryGetToxcastErPathwayModelNavigatorResponse(
            out var toxcastErPathwayModelNavigatorResponseValue)) onToxcastErPathwayModelNavigatorResponse(
            toxcastErPathwayModelNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ToxcastErPathwayModelProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(ToxcastErPathwayModelProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetToxcastErPathwayModelDetailResponse(
                out var value) => other.TryGetToxcastErPathwayModelDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetToxcastErPathwayModelNavigatorResponse(
                out var value) => other.TryGetToxcastErPathwayModelNavigatorResponse(out var otherValue)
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

        if (TryGetToxcastErPathwayModelDetailResponse(out var toxcastErPathwayModelDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(toxcastErPathwayModelDetailResponseValue);
        }
        else if (TryGetToxcastErPathwayModelNavigatorResponse(out var toxcastErPathwayModelNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(toxcastErPathwayModelNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ToxcastErPathwayModelProjectionResponseConverter : JsonConverter<ToxcastErPathwayModelProjectionResponse>
{
    public override ToxcastErPathwayModelProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => ToxcastErPathwayModelProjectionResponse.ToxcastErPathwayModelDetailResponse(
                root.Deserialize<ToxcastErPathwayModelDetailResponse>(options)!),
            "cipher-toxcast-er" => ToxcastErPathwayModelProjectionResponse.ToxcastErPathwayModelNavigatorResponse(
                root.Deserialize<ToxcastErPathwayModelNavigatorResponse>(options)!),
            _ => ToxcastErPathwayModelProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        ToxcastErPathwayModelProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetToxcastErPathwayModelDetailResponse(out var toxcastErPathwayModelDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, toxcastErPathwayModelDetailResponseValue, options);
        }
        else if (value.TryGetToxcastErPathwayModelNavigatorResponse(
            out var toxcastErPathwayModelNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, toxcastErPathwayModelNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(ToxcastErPathwayModelProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
