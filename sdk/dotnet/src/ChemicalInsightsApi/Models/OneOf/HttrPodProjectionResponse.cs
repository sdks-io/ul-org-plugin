using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// HttrPod item returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(HttrPodProjectionResponseConverter))]
public record HttrPodProjectionResponse
{
    private readonly Optional<HttrPodDetailResponse> _httrPodDetailResponseValue;

    private readonly Optional<HttrPodNavigatorResponse> _httrPodNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private HttrPodProjectionResponse(Optional<HttrPodDetailResponse> httrPodDetailResponseValue,
        Optional<HttrPodNavigatorResponse> httrPodNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _httrPodDetailResponseValue = httrPodDetailResponseValue;
        _httrPodNavigatorResponseValue = httrPodNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static HttrPodProjectionResponse HttrPodDetailResponse(HttrPodDetailResponse value) =>
        new(Optional<HttrPodDetailResponse>.Some(value), default, default);

    public static HttrPodProjectionResponse HttrPodNavigatorResponse(HttrPodNavigatorResponse value) =>
        new(default, Optional<HttrPodNavigatorResponse>.Some(value), default);

    internal static HttrPodProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetHttrPodDetailResponse([NotNullWhen(true)] out HttrPodDetailResponse? value) =>
        _httrPodDetailResponseValue.TryGetValue(out value);

    public bool TryGetHttrPodNavigatorResponse([NotNullWhen(true)] out HttrPodNavigatorResponse? value) =>
        _httrPodNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator HttrPodProjectionResponse(HttrPodDetailResponse value) =>
        HttrPodDetailResponse(value);

    public static implicit operator HttrPodProjectionResponse(HttrPodNavigatorResponse value) =>
        HttrPodNavigatorResponse(value);

    public TResult Match<TResult>(Func<HttrPodDetailResponse, TResult> onHttrPodDetailResponse,
        Func<HttrPodNavigatorResponse, TResult> onHttrPodNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetHttrPodDetailResponse(out var httrPodDetailResponseValue) => onHttrPodDetailResponse(
                httrPodDetailResponseValue),
            _ when TryGetHttrPodNavigatorResponse(out var httrPodNavigatorResponseValue) => onHttrPodNavigatorResponse(
                httrPodNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(HttrPodProjectionResponse)} holds no value.")
        };

    public void Match(Action<HttrPodDetailResponse> onHttrPodDetailResponse,
        Action<HttrPodNavigatorResponse> onHttrPodNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetHttrPodDetailResponse(out var httrPodDetailResponseValue)) onHttrPodDetailResponse(
            httrPodDetailResponseValue);
        else if (TryGetHttrPodNavigatorResponse(out var httrPodNavigatorResponseValue)) onHttrPodNavigatorResponse(
            httrPodNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(HttrPodProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(HttrPodProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetHttrPodDetailResponse(out var value) => other.TryGetHttrPodDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetHttrPodNavigatorResponse(out var value) => other.TryGetHttrPodNavigatorResponse(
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

        if (TryGetHttrPodDetailResponse(out var httrPodDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(httrPodDetailResponseValue);
        }
        else if (TryGetHttrPodNavigatorResponse(out var httrPodNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(httrPodNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class HttrPodProjectionResponseConverter : JsonConverter<HttrPodProjectionResponse>
{
    public override HttrPodProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => HttrPodProjectionResponse.HttrPodDetailResponse(root.Deserialize<HttrPodDetailResponse>(
                options)!),
            "cipher-httr-pod" => HttrPodProjectionResponse.HttrPodNavigatorResponse(
                root.Deserialize<HttrPodNavigatorResponse>(options)!),
            _ => HttrPodProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, HttrPodProjectionResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetHttrPodDetailResponse(out var httrPodDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, httrPodDetailResponseValue, options);
        }
        else if (value.TryGetHttrPodNavigatorResponse(out var httrPodNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, httrPodNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(HttrPodProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
