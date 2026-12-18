using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Emission row for search by chemical ID (GET and batch POST); the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(EmissionProjectionResponseConverter))]
public record EmissionProjectionResponse
{
    private readonly Optional<EmissionDetailResponse> _emissionDetailResponseValue;

    private readonly Optional<NavigatorEmissionSummaryResponse> _navigatorEmissionSummaryResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private EmissionProjectionResponse(Optional<EmissionDetailResponse> emissionDetailResponseValue,
        Optional<NavigatorEmissionSummaryResponse> navigatorEmissionSummaryResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _emissionDetailResponseValue = emissionDetailResponseValue;
        _navigatorEmissionSummaryResponseValue = navigatorEmissionSummaryResponseValue;
        _unknownValue = unknownValue;
    }

    public static EmissionProjectionResponse EmissionDetailResponse(EmissionDetailResponse value) =>
        new(Optional<EmissionDetailResponse>.Some(value), default, default);

    public static EmissionProjectionResponse NavigatorEmissionSummaryResponse(NavigatorEmissionSummaryResponse value) =>
        new(default, Optional<NavigatorEmissionSummaryResponse>.Some(value), default);

    internal static EmissionProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetEmissionDetailResponse([NotNullWhen(true)] out EmissionDetailResponse? value) =>
        _emissionDetailResponseValue.TryGetValue(out value);

    public bool TryGetNavigatorEmissionSummaryResponse([NotNullWhen(true)] out NavigatorEmissionSummaryResponse? value) =>
        _navigatorEmissionSummaryResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator EmissionProjectionResponse(EmissionDetailResponse value) =>
        EmissionDetailResponse(value);

    public static implicit operator EmissionProjectionResponse(NavigatorEmissionSummaryResponse value) =>
        NavigatorEmissionSummaryResponse(value);

    public TResult Match<TResult>(Func<EmissionDetailResponse, TResult> onEmissionDetailResponse,
        Func<NavigatorEmissionSummaryResponse, TResult> onNavigatorEmissionSummaryResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetEmissionDetailResponse(out var emissionDetailResponseValue) => onEmissionDetailResponse(
                emissionDetailResponseValue),
            _ when TryGetNavigatorEmissionSummaryResponse(
                out var navigatorEmissionSummaryResponseValue) => onNavigatorEmissionSummaryResponse(
                navigatorEmissionSummaryResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(EmissionProjectionResponse)} holds no value.")
        };

    public void Match(Action<EmissionDetailResponse> onEmissionDetailResponse,
        Action<NavigatorEmissionSummaryResponse> onNavigatorEmissionSummaryResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetEmissionDetailResponse(out var emissionDetailResponseValue)) onEmissionDetailResponse(
            emissionDetailResponseValue);
        else if (TryGetNavigatorEmissionSummaryResponse(
            out var navigatorEmissionSummaryResponseValue)) onNavigatorEmissionSummaryResponse(
            navigatorEmissionSummaryResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(EmissionProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(EmissionProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetEmissionDetailResponse(out var value) => other.TryGetEmissionDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetNavigatorEmissionSummaryResponse(
                out var value) => other.TryGetNavigatorEmissionSummaryResponse(out var otherValue)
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

        if (TryGetEmissionDetailResponse(out var emissionDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(emissionDetailResponseValue);
        }
        else if (TryGetNavigatorEmissionSummaryResponse(out var navigatorEmissionSummaryResponseValue))
        {
            hash.Add(1);
            hash.AddValue(navigatorEmissionSummaryResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class EmissionProjectionResponseConverter : JsonConverter<EmissionProjectionResponse>
{
    public override EmissionProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => EmissionProjectionResponse.EmissionDetailResponse(root.Deserialize<EmissionDetailResponse>(
                options)!),
            "cipher-emission-summary" => EmissionProjectionResponse.NavigatorEmissionSummaryResponse(
                root.Deserialize<NavigatorEmissionSummaryResponse>(options)!),
            _ => EmissionProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, EmissionProjectionResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetEmissionDetailResponse(out var emissionDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, emissionDetailResponseValue, options);
        }
        else if (value.TryGetNavigatorEmissionSummaryResponse(out var navigatorEmissionSummaryResponseValue))
        {
            JsonSerializer.Serialize(writer, navigatorEmissionSummaryResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(EmissionProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
