using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// HttrSignature item returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(HttrSignatureProjectionResponseConverter))]
public record HttrSignatureProjectionResponse
{
    private readonly Optional<HttrSignatureDetailResponse> _httrSignatureDetailResponseValue;

    private readonly Optional<HttrSignatureNavigatorWrapperResponse> _httrSignatureNavigatorWrapperResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private HttrSignatureProjectionResponse(Optional<HttrSignatureDetailResponse> httrSignatureDetailResponseValue,
        Optional<HttrSignatureNavigatorWrapperResponse> httrSignatureNavigatorWrapperResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _httrSignatureDetailResponseValue = httrSignatureDetailResponseValue;
        _httrSignatureNavigatorWrapperResponseValue = httrSignatureNavigatorWrapperResponseValue;
        _unknownValue = unknownValue;
    }

    public static HttrSignatureProjectionResponse HttrSignatureDetailResponse(HttrSignatureDetailResponse value) =>
        new(Optional<HttrSignatureDetailResponse>.Some(value), default, default);

    public static HttrSignatureProjectionResponse HttrSignatureNavigatorWrapperResponse(HttrSignatureNavigatorWrapperResponse value) =>
        new(default, Optional<HttrSignatureNavigatorWrapperResponse>.Some(value), default);

    internal static HttrSignatureProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetHttrSignatureDetailResponse([NotNullWhen(true)] out HttrSignatureDetailResponse? value) =>
        _httrSignatureDetailResponseValue.TryGetValue(out value);

    public bool TryGetHttrSignatureNavigatorWrapperResponse([NotNullWhen(true)] out HttrSignatureNavigatorWrapperResponse? value) =>
        _httrSignatureNavigatorWrapperResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator HttrSignatureProjectionResponse(HttrSignatureDetailResponse value) =>
        HttrSignatureDetailResponse(value);

    public static implicit operator HttrSignatureProjectionResponse(HttrSignatureNavigatorWrapperResponse value) =>
        HttrSignatureNavigatorWrapperResponse(value);

    public TResult Match<TResult>(Func<HttrSignatureDetailResponse, TResult> onHttrSignatureDetailResponse,
        Func<HttrSignatureNavigatorWrapperResponse, TResult> onHttrSignatureNavigatorWrapperResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetHttrSignatureDetailResponse(
                out var httrSignatureDetailResponseValue) => onHttrSignatureDetailResponse(
                httrSignatureDetailResponseValue),
            _ when TryGetHttrSignatureNavigatorWrapperResponse(
                out var httrSignatureNavigatorWrapperResponseValue) => onHttrSignatureNavigatorWrapperResponse(
                httrSignatureNavigatorWrapperResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(HttrSignatureProjectionResponse)} holds no value.")
        };

    public void Match(Action<HttrSignatureDetailResponse> onHttrSignatureDetailResponse,
        Action<HttrSignatureNavigatorWrapperResponse> onHttrSignatureNavigatorWrapperResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetHttrSignatureDetailResponse(out var httrSignatureDetailResponseValue)) onHttrSignatureDetailResponse(
            httrSignatureDetailResponseValue);
        else if (TryGetHttrSignatureNavigatorWrapperResponse(
            out var httrSignatureNavigatorWrapperResponseValue)) onHttrSignatureNavigatorWrapperResponse(
            httrSignatureNavigatorWrapperResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(HttrSignatureProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(HttrSignatureProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetHttrSignatureDetailResponse(out var value) => other.TryGetHttrSignatureDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetHttrSignatureNavigatorWrapperResponse(
                out var value) => other.TryGetHttrSignatureNavigatorWrapperResponse(out var otherValue)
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

        if (TryGetHttrSignatureDetailResponse(out var httrSignatureDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(httrSignatureDetailResponseValue);
        }
        else if (TryGetHttrSignatureNavigatorWrapperResponse(out var httrSignatureNavigatorWrapperResponseValue))
        {
            hash.Add(1);
            hash.AddValue(httrSignatureNavigatorWrapperResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class HttrSignatureProjectionResponseConverter : JsonConverter<HttrSignatureProjectionResponse>
{
    public override HttrSignatureProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => HttrSignatureProjectionResponse.HttrSignatureDetailResponse(
                root.Deserialize<HttrSignatureDetailResponse>(options)!),
            "cipher-httr-signature" => HttrSignatureProjectionResponse.HttrSignatureNavigatorWrapperResponse(
                root.Deserialize<HttrSignatureNavigatorWrapperResponse>(options)!),
            _ => HttrSignatureProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        HttrSignatureProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetHttrSignatureDetailResponse(out var httrSignatureDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, httrSignatureDetailResponseValue, options);
        }
        else if (value.TryGetHttrSignatureNavigatorWrapperResponse(out var httrSignatureNavigatorWrapperResponseValue))
        {
            JsonSerializer.Serialize(writer, httrSignatureNavigatorWrapperResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(HttrSignatureProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
