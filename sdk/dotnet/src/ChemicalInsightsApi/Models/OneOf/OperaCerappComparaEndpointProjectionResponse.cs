using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// OperaCerappComparaEndpoint row returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(OperaCerappComparaEndpointProjectionResponseConverter))]
public record OperaCerappComparaEndpointProjectionResponse
{
    private readonly Optional<OperaCerappComparaEndpointDetailResponse> _operaCerappComparaEndpointDetailResponseValue;

    private readonly Optional<OperaCerappComparaEndpointNavigatorResponse> _operaCerappComparaEndpointNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private OperaCerappComparaEndpointProjectionResponse(Optional<OperaCerappComparaEndpointDetailResponse> operaCerappComparaEndpointDetailResponseValue,
        Optional<OperaCerappComparaEndpointNavigatorResponse> operaCerappComparaEndpointNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _operaCerappComparaEndpointDetailResponseValue = operaCerappComparaEndpointDetailResponseValue;
        _operaCerappComparaEndpointNavigatorResponseValue = operaCerappComparaEndpointNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static OperaCerappComparaEndpointProjectionResponse OperaCerappComparaEndpointDetailResponse(OperaCerappComparaEndpointDetailResponse value) =>
        new(Optional<OperaCerappComparaEndpointDetailResponse>.Some(value), default, default);

    public static OperaCerappComparaEndpointProjectionResponse OperaCerappComparaEndpointNavigatorResponse(OperaCerappComparaEndpointNavigatorResponse value) =>
        new(default, Optional<OperaCerappComparaEndpointNavigatorResponse>.Some(value), default);

    internal static OperaCerappComparaEndpointProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetOperaCerappComparaEndpointDetailResponse([NotNullWhen(true)] out OperaCerappComparaEndpointDetailResponse? value) =>
        _operaCerappComparaEndpointDetailResponseValue.TryGetValue(out value);

    public bool TryGetOperaCerappComparaEndpointNavigatorResponse([NotNullWhen(true)] out OperaCerappComparaEndpointNavigatorResponse? value) =>
        _operaCerappComparaEndpointNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator OperaCerappComparaEndpointProjectionResponse(OperaCerappComparaEndpointDetailResponse value) =>
        OperaCerappComparaEndpointDetailResponse(value);

    public static implicit operator OperaCerappComparaEndpointProjectionResponse(OperaCerappComparaEndpointNavigatorResponse value) =>
        OperaCerappComparaEndpointNavigatorResponse(value);

    public TResult Match<TResult>(Func<OperaCerappComparaEndpointDetailResponse, TResult> onOperaCerappComparaEndpointDetailResponse,
        Func<OperaCerappComparaEndpointNavigatorResponse, TResult> onOperaCerappComparaEndpointNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetOperaCerappComparaEndpointDetailResponse(
                out var operaCerappComparaEndpointDetailResponseValue) => onOperaCerappComparaEndpointDetailResponse(
                operaCerappComparaEndpointDetailResponseValue),
            _ when TryGetOperaCerappComparaEndpointNavigatorResponse(
                out var operaCerappComparaEndpointNavigatorResponseValue) => onOperaCerappComparaEndpointNavigatorResponse(
                operaCerappComparaEndpointNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(OperaCerappComparaEndpointProjectionResponse)} holds no value.")
        };

    public void Match(Action<OperaCerappComparaEndpointDetailResponse> onOperaCerappComparaEndpointDetailResponse,
        Action<OperaCerappComparaEndpointNavigatorResponse> onOperaCerappComparaEndpointNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetOperaCerappComparaEndpointDetailResponse(
            out var operaCerappComparaEndpointDetailResponseValue)) onOperaCerappComparaEndpointDetailResponse(
            operaCerappComparaEndpointDetailResponseValue);
        else if (TryGetOperaCerappComparaEndpointNavigatorResponse(
            out var operaCerappComparaEndpointNavigatorResponseValue)) onOperaCerappComparaEndpointNavigatorResponse(
            operaCerappComparaEndpointNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException(
            $"{nameof(OperaCerappComparaEndpointProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(OperaCerappComparaEndpointProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetOperaCerappComparaEndpointDetailResponse(
                out var value) => other.TryGetOperaCerappComparaEndpointDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetOperaCerappComparaEndpointNavigatorResponse(
                out var value) => other.TryGetOperaCerappComparaEndpointNavigatorResponse(out var otherValue)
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

        if (TryGetOperaCerappComparaEndpointDetailResponse(out var operaCerappComparaEndpointDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(operaCerappComparaEndpointDetailResponseValue);
        }
        else if (TryGetOperaCerappComparaEndpointNavigatorResponse(
            out var operaCerappComparaEndpointNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(operaCerappComparaEndpointNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class OperaCerappComparaEndpointProjectionResponseConverter : JsonConverter<OperaCerappComparaEndpointProjectionResponse>
{
    public override OperaCerappComparaEndpointProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => OperaCerappComparaEndpointProjectionResponse.OperaCerappComparaEndpointDetailResponse(
                root.Deserialize<OperaCerappComparaEndpointDetailResponse>(options)!),
            "cipher-compara" => OperaCerappComparaEndpointProjectionResponse.OperaCerappComparaEndpointNavigatorResponse(
                root.Deserialize<OperaCerappComparaEndpointNavigatorResponse>(options)!),
            _ => OperaCerappComparaEndpointProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        OperaCerappComparaEndpointProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetOperaCerappComparaEndpointDetailResponse(out var operaCerappComparaEndpointDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, operaCerappComparaEndpointDetailResponseValue, options);
        }
        else if (value.TryGetOperaCerappComparaEndpointNavigatorResponse(
            out var operaCerappComparaEndpointNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, operaCerappComparaEndpointNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(OperaCerappComparaEndpointProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
