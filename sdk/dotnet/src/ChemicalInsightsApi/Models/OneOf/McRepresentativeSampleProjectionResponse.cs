using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the mc representative sample endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(McRepresentativeSampleProjectionResponseConverter))]
public record McRepresentativeSampleProjectionResponse
{
    private readonly Optional<McRepresentativeSampleSearchResponse> _mcRepresentativeSampleSearchResponseValue;

    private readonly Optional<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse> _mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private McRepresentativeSampleProjectionResponse(Optional<McRepresentativeSampleSearchResponse> mcRepresentativeSampleSearchResponseValue,
        Optional<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse> mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _mcRepresentativeSampleSearchResponseValue = mcRepresentativeSampleSearchResponseValue;
        _mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue =
            mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static McRepresentativeSampleProjectionResponse McRepresentativeSampleSearchResponse(McRepresentativeSampleSearchResponse value) =>
        new(Optional<McRepresentativeSampleSearchResponse>.Some(value), default, default);

    public static McRepresentativeSampleProjectionResponse McRepresentativeSampleNavigatorMbcDistHistoSearchResponse(McRepresentativeSampleNavigatorMbcDistHistoSearchResponse value) =>
        new(default, Optional<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse>.Some(value), default);

    internal static McRepresentativeSampleProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetMcRepresentativeSampleSearchResponse([NotNullWhen(true)] out McRepresentativeSampleSearchResponse? value) =>
        _mcRepresentativeSampleSearchResponseValue.TryGetValue(out value);

    public bool TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse([NotNullWhen(true)] out McRepresentativeSampleNavigatorMbcDistHistoSearchResponse? value) =>
        _mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator McRepresentativeSampleProjectionResponse(McRepresentativeSampleSearchResponse value) =>
        McRepresentativeSampleSearchResponse(value);

    public static implicit operator McRepresentativeSampleProjectionResponse(McRepresentativeSampleNavigatorMbcDistHistoSearchResponse value) =>
        McRepresentativeSampleNavigatorMbcDistHistoSearchResponse(value);

    public TResult Match<TResult>(Func<McRepresentativeSampleSearchResponse, TResult> onMcRepresentativeSampleSearchResponse,
        Func<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse, TResult> onMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetMcRepresentativeSampleSearchResponse(
                out var mcRepresentativeSampleSearchResponseValue) => onMcRepresentativeSampleSearchResponse(
                mcRepresentativeSampleSearchResponseValue),
            _ when TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
                out var mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue) => onMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
                mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(McRepresentativeSampleProjectionResponse)} holds no value.")
        };

    public void Match(Action<McRepresentativeSampleSearchResponse> onMcRepresentativeSampleSearchResponse,
        Action<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse> onMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetMcRepresentativeSampleSearchResponse(
            out var mcRepresentativeSampleSearchResponseValue)) onMcRepresentativeSampleSearchResponse(
            mcRepresentativeSampleSearchResponseValue);
        else if (TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
            out var mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue)) onMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
            mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(McRepresentativeSampleProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(McRepresentativeSampleProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetMcRepresentativeSampleSearchResponse(
                out var value) => other.TryGetMcRepresentativeSampleSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
                out var value) => other.TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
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

        if (TryGetMcRepresentativeSampleSearchResponse(out var mcRepresentativeSampleSearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(mcRepresentativeSampleSearchResponseValue);
        }
        else if (TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
            out var mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class McRepresentativeSampleProjectionResponseConverter : JsonConverter<McRepresentativeSampleProjectionResponse>
{
    public override McRepresentativeSampleProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => McRepresentativeSampleProjectionResponse.McRepresentativeSampleSearchResponse(
                root.Deserialize<McRepresentativeSampleSearchResponse>(options)!),
            "cipher-mbc-dist-histo" => McRepresentativeSampleProjectionResponse.McRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
                root.Deserialize<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse>(options)!),
            _ => McRepresentativeSampleProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        McRepresentativeSampleProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetMcRepresentativeSampleSearchResponse(out var mcRepresentativeSampleSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, mcRepresentativeSampleSearchResponseValue, options);
        }
        else if (value.TryGetMcRepresentativeSampleNavigatorMbcDistHistoSearchResponse(
            out var mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(McRepresentativeSampleProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
