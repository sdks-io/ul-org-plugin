using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// OperaCatmosEndpoint row returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(OperaCatmosEndpointProjectionResponseConverter))]
public record OperaCatmosEndpointProjectionResponse
{
    private readonly Optional<OperaCatmosEndpointDetailResponse> _operaCatmosEndpointDetailResponseValue;

    private readonly Optional<OperaCatmosEndpointNavigatorResponse> _operaCatmosEndpointNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private OperaCatmosEndpointProjectionResponse(Optional<OperaCatmosEndpointDetailResponse> operaCatmosEndpointDetailResponseValue,
        Optional<OperaCatmosEndpointNavigatorResponse> operaCatmosEndpointNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _operaCatmosEndpointDetailResponseValue = operaCatmosEndpointDetailResponseValue;
        _operaCatmosEndpointNavigatorResponseValue = operaCatmosEndpointNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static OperaCatmosEndpointProjectionResponse OperaCatmosEndpointDetailResponse(OperaCatmosEndpointDetailResponse value) =>
        new(Optional<OperaCatmosEndpointDetailResponse>.Some(value), default, default);

    public static OperaCatmosEndpointProjectionResponse OperaCatmosEndpointNavigatorResponse(OperaCatmosEndpointNavigatorResponse value) =>
        new(default, Optional<OperaCatmosEndpointNavigatorResponse>.Some(value), default);

    internal static OperaCatmosEndpointProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetOperaCatmosEndpointDetailResponse([NotNullWhen(true)] out OperaCatmosEndpointDetailResponse? value) =>
        _operaCatmosEndpointDetailResponseValue.TryGetValue(out value);

    public bool TryGetOperaCatmosEndpointNavigatorResponse([NotNullWhen(true)] out OperaCatmosEndpointNavigatorResponse? value) =>
        _operaCatmosEndpointNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator OperaCatmosEndpointProjectionResponse(OperaCatmosEndpointDetailResponse value) =>
        OperaCatmosEndpointDetailResponse(value);

    public static implicit operator OperaCatmosEndpointProjectionResponse(OperaCatmosEndpointNavigatorResponse value) =>
        OperaCatmosEndpointNavigatorResponse(value);

    public TResult Match<TResult>(Func<OperaCatmosEndpointDetailResponse, TResult> onOperaCatmosEndpointDetailResponse,
        Func<OperaCatmosEndpointNavigatorResponse, TResult> onOperaCatmosEndpointNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetOperaCatmosEndpointDetailResponse(
                out var operaCatmosEndpointDetailResponseValue) => onOperaCatmosEndpointDetailResponse(
                operaCatmosEndpointDetailResponseValue),
            _ when TryGetOperaCatmosEndpointNavigatorResponse(
                out var operaCatmosEndpointNavigatorResponseValue) => onOperaCatmosEndpointNavigatorResponse(
                operaCatmosEndpointNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(OperaCatmosEndpointProjectionResponse)} holds no value.")
        };

    public void Match(Action<OperaCatmosEndpointDetailResponse> onOperaCatmosEndpointDetailResponse,
        Action<OperaCatmosEndpointNavigatorResponse> onOperaCatmosEndpointNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetOperaCatmosEndpointDetailResponse(
            out var operaCatmosEndpointDetailResponseValue)) onOperaCatmosEndpointDetailResponse(
            operaCatmosEndpointDetailResponseValue);
        else if (TryGetOperaCatmosEndpointNavigatorResponse(
            out var operaCatmosEndpointNavigatorResponseValue)) onOperaCatmosEndpointNavigatorResponse(
            operaCatmosEndpointNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(OperaCatmosEndpointProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(OperaCatmosEndpointProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetOperaCatmosEndpointDetailResponse(
                out var value) => other.TryGetOperaCatmosEndpointDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetOperaCatmosEndpointNavigatorResponse(
                out var value) => other.TryGetOperaCatmosEndpointNavigatorResponse(out var otherValue)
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

        if (TryGetOperaCatmosEndpointDetailResponse(out var operaCatmosEndpointDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(operaCatmosEndpointDetailResponseValue);
        }
        else if (TryGetOperaCatmosEndpointNavigatorResponse(out var operaCatmosEndpointNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(operaCatmosEndpointNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class OperaCatmosEndpointProjectionResponseConverter : JsonConverter<OperaCatmosEndpointProjectionResponse>
{
    public override OperaCatmosEndpointProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => OperaCatmosEndpointProjectionResponse.OperaCatmosEndpointDetailResponse(
                root.Deserialize<OperaCatmosEndpointDetailResponse>(options)!),
            "cipher-catmos" => OperaCatmosEndpointProjectionResponse.OperaCatmosEndpointNavigatorResponse(
                root.Deserialize<OperaCatmosEndpointNavigatorResponse>(options)!),
            _ => OperaCatmosEndpointProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        OperaCatmosEndpointProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetOperaCatmosEndpointDetailResponse(out var operaCatmosEndpointDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, operaCatmosEndpointDetailResponseValue, options);
        }
        else if (value.TryGetOperaCatmosEndpointNavigatorResponse(out var operaCatmosEndpointNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, operaCatmosEndpointNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(OperaCatmosEndpointProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
