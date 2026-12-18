using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// HtppFeature item returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(HtppFeatureProjectionResponseConverter))]
public record HtppFeatureProjectionResponse
{
    private readonly Optional<HtppFeatureDetailResponse> _htppFeatureDetailResponseValue;

    private readonly Optional<HtppFeatureNavigatorWrapperResponse> _htppFeatureNavigatorWrapperResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private HtppFeatureProjectionResponse(Optional<HtppFeatureDetailResponse> htppFeatureDetailResponseValue,
        Optional<HtppFeatureNavigatorWrapperResponse> htppFeatureNavigatorWrapperResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _htppFeatureDetailResponseValue = htppFeatureDetailResponseValue;
        _htppFeatureNavigatorWrapperResponseValue = htppFeatureNavigatorWrapperResponseValue;
        _unknownValue = unknownValue;
    }

    public static HtppFeatureProjectionResponse HtppFeatureDetailResponse(HtppFeatureDetailResponse value) =>
        new(Optional<HtppFeatureDetailResponse>.Some(value), default, default);

    public static HtppFeatureProjectionResponse HtppFeatureNavigatorWrapperResponse(HtppFeatureNavigatorWrapperResponse value) =>
        new(default, Optional<HtppFeatureNavigatorWrapperResponse>.Some(value), default);

    internal static HtppFeatureProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetHtppFeatureDetailResponse([NotNullWhen(true)] out HtppFeatureDetailResponse? value) =>
        _htppFeatureDetailResponseValue.TryGetValue(out value);

    public bool TryGetHtppFeatureNavigatorWrapperResponse([NotNullWhen(true)] out HtppFeatureNavigatorWrapperResponse? value) =>
        _htppFeatureNavigatorWrapperResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator HtppFeatureProjectionResponse(HtppFeatureDetailResponse value) =>
        HtppFeatureDetailResponse(value);

    public static implicit operator HtppFeatureProjectionResponse(HtppFeatureNavigatorWrapperResponse value) =>
        HtppFeatureNavigatorWrapperResponse(value);

    public TResult Match<TResult>(Func<HtppFeatureDetailResponse, TResult> onHtppFeatureDetailResponse,
        Func<HtppFeatureNavigatorWrapperResponse, TResult> onHtppFeatureNavigatorWrapperResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetHtppFeatureDetailResponse(
                out var htppFeatureDetailResponseValue) => onHtppFeatureDetailResponse(htppFeatureDetailResponseValue),
            _ when TryGetHtppFeatureNavigatorWrapperResponse(
                out var htppFeatureNavigatorWrapperResponseValue) => onHtppFeatureNavigatorWrapperResponse(
                htppFeatureNavigatorWrapperResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(HtppFeatureProjectionResponse)} holds no value.")
        };

    public void Match(Action<HtppFeatureDetailResponse> onHtppFeatureDetailResponse,
        Action<HtppFeatureNavigatorWrapperResponse> onHtppFeatureNavigatorWrapperResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetHtppFeatureDetailResponse(out var htppFeatureDetailResponseValue)) onHtppFeatureDetailResponse(
            htppFeatureDetailResponseValue);
        else if (TryGetHtppFeatureNavigatorWrapperResponse(
            out var htppFeatureNavigatorWrapperResponseValue)) onHtppFeatureNavigatorWrapperResponse(
            htppFeatureNavigatorWrapperResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(HtppFeatureProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(HtppFeatureProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetHtppFeatureDetailResponse(out var value) => other.TryGetHtppFeatureDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetHtppFeatureNavigatorWrapperResponse(
                out var value) => other.TryGetHtppFeatureNavigatorWrapperResponse(out var otherValue)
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

        if (TryGetHtppFeatureDetailResponse(out var htppFeatureDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(htppFeatureDetailResponseValue);
        }
        else if (TryGetHtppFeatureNavigatorWrapperResponse(out var htppFeatureNavigatorWrapperResponseValue))
        {
            hash.Add(1);
            hash.AddValue(htppFeatureNavigatorWrapperResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class HtppFeatureProjectionResponseConverter : JsonConverter<HtppFeatureProjectionResponse>
{
    public override HtppFeatureProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => HtppFeatureProjectionResponse.HtppFeatureDetailResponse(
                root.Deserialize<HtppFeatureDetailResponse>(options)!),
            "cipher-htpp-feature" => HtppFeatureProjectionResponse.HtppFeatureNavigatorWrapperResponse(
                root.Deserialize<HtppFeatureNavigatorWrapperResponse>(options)!),
            _ => HtppFeatureProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        HtppFeatureProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetHtppFeatureDetailResponse(out var htppFeatureDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, htppFeatureDetailResponseValue, options);
        }
        else if (value.TryGetHtppFeatureNavigatorWrapperResponse(out var htppFeatureNavigatorWrapperResponseValue))
        {
            JsonSerializer.Serialize(writer, htppFeatureNavigatorWrapperResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(HtppFeatureProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
