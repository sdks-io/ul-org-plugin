using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Predicted emission row for GET search by chemical ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(PredictedEmissionProjectionResponseConverter))]
public record PredictedEmissionProjectionResponse
{
    private readonly Optional<PredictedEmissionDetailResponse> _predictedEmissionDetailResponseValue;

    private readonly Optional<NavigatorEmissionSummaryResponse> _navigatorEmissionSummaryResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private PredictedEmissionProjectionResponse(Optional<PredictedEmissionDetailResponse> predictedEmissionDetailResponseValue,
        Optional<NavigatorEmissionSummaryResponse> navigatorEmissionSummaryResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _predictedEmissionDetailResponseValue = predictedEmissionDetailResponseValue;
        _navigatorEmissionSummaryResponseValue = navigatorEmissionSummaryResponseValue;
        _unknownValue = unknownValue;
    }

    public static PredictedEmissionProjectionResponse PredictedEmissionDetailResponse(PredictedEmissionDetailResponse value) =>
        new(Optional<PredictedEmissionDetailResponse>.Some(value), default, default);

    public static PredictedEmissionProjectionResponse NavigatorEmissionSummaryResponse(NavigatorEmissionSummaryResponse value) =>
        new(default, Optional<NavigatorEmissionSummaryResponse>.Some(value), default);

    internal static PredictedEmissionProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetPredictedEmissionDetailResponse([NotNullWhen(true)] out PredictedEmissionDetailResponse? value) =>
        _predictedEmissionDetailResponseValue.TryGetValue(out value);

    public bool TryGetNavigatorEmissionSummaryResponse([NotNullWhen(true)] out NavigatorEmissionSummaryResponse? value) =>
        _navigatorEmissionSummaryResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator PredictedEmissionProjectionResponse(PredictedEmissionDetailResponse value) =>
        PredictedEmissionDetailResponse(value);

    public static implicit operator PredictedEmissionProjectionResponse(NavigatorEmissionSummaryResponse value) =>
        NavigatorEmissionSummaryResponse(value);

    public TResult Match<TResult>(Func<PredictedEmissionDetailResponse, TResult> onPredictedEmissionDetailResponse,
        Func<NavigatorEmissionSummaryResponse, TResult> onNavigatorEmissionSummaryResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetPredictedEmissionDetailResponse(
                out var predictedEmissionDetailResponseValue) => onPredictedEmissionDetailResponse(
                predictedEmissionDetailResponseValue),
            _ when TryGetNavigatorEmissionSummaryResponse(
                out var navigatorEmissionSummaryResponseValue) => onNavigatorEmissionSummaryResponse(
                navigatorEmissionSummaryResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(PredictedEmissionProjectionResponse)} holds no value.")
        };

    public void Match(Action<PredictedEmissionDetailResponse> onPredictedEmissionDetailResponse,
        Action<NavigatorEmissionSummaryResponse> onNavigatorEmissionSummaryResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetPredictedEmissionDetailResponse(
            out var predictedEmissionDetailResponseValue)) onPredictedEmissionDetailResponse(
            predictedEmissionDetailResponseValue);
        else if (TryGetNavigatorEmissionSummaryResponse(
            out var navigatorEmissionSummaryResponseValue)) onNavigatorEmissionSummaryResponse(
            navigatorEmissionSummaryResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(PredictedEmissionProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(PredictedEmissionProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetPredictedEmissionDetailResponse(out var value) => other.TryGetPredictedEmissionDetailResponse(
                    out var otherValue)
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

        if (TryGetPredictedEmissionDetailResponse(out var predictedEmissionDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(predictedEmissionDetailResponseValue);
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

file sealed class PredictedEmissionProjectionResponseConverter : JsonConverter<PredictedEmissionProjectionResponse>
{
    public override PredictedEmissionProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => PredictedEmissionProjectionResponse.PredictedEmissionDetailResponse(
                root.Deserialize<PredictedEmissionDetailResponse>(options)!),
            "cipher-emission-summary" => PredictedEmissionProjectionResponse.NavigatorEmissionSummaryResponse(
                root.Deserialize<NavigatorEmissionSummaryResponse>(options)!),
            _ => PredictedEmissionProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        PredictedEmissionProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetPredictedEmissionDetailResponse(out var predictedEmissionDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, predictedEmissionDetailResponseValue, options);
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
            throw new JsonException(
                $"{nameof(PredictedEmissionProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
