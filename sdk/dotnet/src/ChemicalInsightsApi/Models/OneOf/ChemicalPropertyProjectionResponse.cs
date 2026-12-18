using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Chemical properties row; the projection property selects the variant. 'detail' is the default raw-row variant returned when no projection is requested.
/// </summary>
[JsonConverter(typeof(ChemicalPropertyProjectionResponseConverter))]
public record ChemicalPropertyProjectionResponse
{
    private readonly Optional<ChemicalPropertyDetailResponse> _chemicalPropertyDetailResponseValue;

    private readonly Optional<ChemicalPropertyCipherChemPropsResponse> _chemicalPropertyCipherChemPropsResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ChemicalPropertyProjectionResponse(Optional<ChemicalPropertyDetailResponse> chemicalPropertyDetailResponseValue,
        Optional<ChemicalPropertyCipherChemPropsResponse> chemicalPropertyCipherChemPropsResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _chemicalPropertyDetailResponseValue = chemicalPropertyDetailResponseValue;
        _chemicalPropertyCipherChemPropsResponseValue = chemicalPropertyCipherChemPropsResponseValue;
        _unknownValue = unknownValue;
    }

    public static ChemicalPropertyProjectionResponse ChemicalPropertyDetailResponse(ChemicalPropertyDetailResponse value) =>
        new(Optional<ChemicalPropertyDetailResponse>.Some(value), default, default);

    public static ChemicalPropertyProjectionResponse ChemicalPropertyCipherChemPropsResponse(ChemicalPropertyCipherChemPropsResponse value) =>
        new(default, Optional<ChemicalPropertyCipherChemPropsResponse>.Some(value), default);

    internal static ChemicalPropertyProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetChemicalPropertyDetailResponse([NotNullWhen(true)] out ChemicalPropertyDetailResponse? value) =>
        _chemicalPropertyDetailResponseValue.TryGetValue(out value);

    public bool TryGetChemicalPropertyCipherChemPropsResponse([NotNullWhen(true)] out ChemicalPropertyCipherChemPropsResponse? value) =>
        _chemicalPropertyCipherChemPropsResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ChemicalPropertyProjectionResponse(ChemicalPropertyDetailResponse value) =>
        ChemicalPropertyDetailResponse(value);

    public static implicit operator ChemicalPropertyProjectionResponse(ChemicalPropertyCipherChemPropsResponse value) =>
        ChemicalPropertyCipherChemPropsResponse(value);

    public TResult Match<TResult>(Func<ChemicalPropertyDetailResponse, TResult> onChemicalPropertyDetailResponse,
        Func<ChemicalPropertyCipherChemPropsResponse, TResult> onChemicalPropertyCipherChemPropsResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetChemicalPropertyDetailResponse(
                out var chemicalPropertyDetailResponseValue) => onChemicalPropertyDetailResponse(
                chemicalPropertyDetailResponseValue),
            _ when TryGetChemicalPropertyCipherChemPropsResponse(
                out var chemicalPropertyCipherChemPropsResponseValue) => onChemicalPropertyCipherChemPropsResponse(
                chemicalPropertyCipherChemPropsResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(ChemicalPropertyProjectionResponse)} holds no value.")
        };

    public void Match(Action<ChemicalPropertyDetailResponse> onChemicalPropertyDetailResponse,
        Action<ChemicalPropertyCipherChemPropsResponse> onChemicalPropertyCipherChemPropsResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetChemicalPropertyDetailResponse(
            out var chemicalPropertyDetailResponseValue)) onChemicalPropertyDetailResponse(
            chemicalPropertyDetailResponseValue);
        else if (TryGetChemicalPropertyCipherChemPropsResponse(
            out var chemicalPropertyCipherChemPropsResponseValue)) onChemicalPropertyCipherChemPropsResponse(
            chemicalPropertyCipherChemPropsResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ChemicalPropertyProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(ChemicalPropertyProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetChemicalPropertyDetailResponse(out var value) => other.TryGetChemicalPropertyDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalPropertyCipherChemPropsResponse(
                out var value) => other.TryGetChemicalPropertyCipherChemPropsResponse(out var otherValue)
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

        if (TryGetChemicalPropertyDetailResponse(out var chemicalPropertyDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(chemicalPropertyDetailResponseValue);
        }
        else if (TryGetChemicalPropertyCipherChemPropsResponse(out var chemicalPropertyCipherChemPropsResponseValue))
        {
            hash.Add(1);
            hash.AddValue(chemicalPropertyCipherChemPropsResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ChemicalPropertyProjectionResponseConverter : JsonConverter<ChemicalPropertyProjectionResponse>
{
    public override ChemicalPropertyProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => ChemicalPropertyProjectionResponse.ChemicalPropertyDetailResponse(
                root.Deserialize<ChemicalPropertyDetailResponse>(options)!),
            "cipher-chem-props" => ChemicalPropertyProjectionResponse.ChemicalPropertyCipherChemPropsResponse(
                root.Deserialize<ChemicalPropertyCipherChemPropsResponse>(options)!),
            _ => ChemicalPropertyProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        ChemicalPropertyProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetChemicalPropertyDetailResponse(out var chemicalPropertyDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalPropertyDetailResponseValue, options);
        }
        else if (value.TryGetChemicalPropertyCipherChemPropsResponse(
            out var chemicalPropertyCipherChemPropsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalPropertyCipherChemPropsResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(ChemicalPropertyProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
