using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Chemical identifier row; the projection property selects the variant
/// </summary>
[JsonConverter(typeof(ChemicalIdentifierResponseConverter))]
public record ChemicalIdentifierResponse
{
    private readonly Optional<ChemicalIdentifierFullResponse> _chemicalIdentifierFullResponseValue;

    private readonly Optional<ChemicalIdentifierHeaderResponse> _chemicalIdentifierHeaderResponseValue;

    private readonly Optional<ChemicalIdentifierSynonymsResponse> _chemicalIdentifierSynonymsResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ChemicalIdentifierResponse(Optional<ChemicalIdentifierFullResponse> chemicalIdentifierFullResponseValue,
        Optional<ChemicalIdentifierHeaderResponse> chemicalIdentifierHeaderResponseValue,
        Optional<ChemicalIdentifierSynonymsResponse> chemicalIdentifierSynonymsResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _chemicalIdentifierFullResponseValue = chemicalIdentifierFullResponseValue;
        _chemicalIdentifierHeaderResponseValue = chemicalIdentifierHeaderResponseValue;
        _chemicalIdentifierSynonymsResponseValue = chemicalIdentifierSynonymsResponseValue;
        _unknownValue = unknownValue;
    }

    public static ChemicalIdentifierResponse ChemicalIdentifierFullResponse(ChemicalIdentifierFullResponse value) =>
        new(Optional<ChemicalIdentifierFullResponse>.Some(value), default, default, default);

    public static ChemicalIdentifierResponse ChemicalIdentifierHeaderResponse(ChemicalIdentifierHeaderResponse value) =>
        new(default, Optional<ChemicalIdentifierHeaderResponse>.Some(value), default, default);

    public static ChemicalIdentifierResponse ChemicalIdentifierSynonymsResponse(ChemicalIdentifierSynonymsResponse value) =>
        new(default, default, Optional<ChemicalIdentifierSynonymsResponse>.Some(value), default);

    internal static ChemicalIdentifierResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetChemicalIdentifierFullResponse([NotNullWhen(true)] out ChemicalIdentifierFullResponse? value) =>
        _chemicalIdentifierFullResponseValue.TryGetValue(out value);

    public bool TryGetChemicalIdentifierHeaderResponse([NotNullWhen(true)] out ChemicalIdentifierHeaderResponse? value) =>
        _chemicalIdentifierHeaderResponseValue.TryGetValue(out value);

    public bool TryGetChemicalIdentifierSynonymsResponse([NotNullWhen(true)] out ChemicalIdentifierSynonymsResponse? value) =>
        _chemicalIdentifierSynonymsResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ChemicalIdentifierResponse(ChemicalIdentifierFullResponse value) =>
        ChemicalIdentifierFullResponse(value);

    public static implicit operator ChemicalIdentifierResponse(ChemicalIdentifierHeaderResponse value) =>
        ChemicalIdentifierHeaderResponse(value);

    public static implicit operator ChemicalIdentifierResponse(ChemicalIdentifierSynonymsResponse value) =>
        ChemicalIdentifierSynonymsResponse(value);

    public TResult Match<TResult>(Func<ChemicalIdentifierFullResponse, TResult> onChemicalIdentifierFullResponse,
        Func<ChemicalIdentifierHeaderResponse, TResult> onChemicalIdentifierHeaderResponse,
        Func<ChemicalIdentifierSynonymsResponse, TResult> onChemicalIdentifierSynonymsResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetChemicalIdentifierFullResponse(
                out var chemicalIdentifierFullResponseValue) => onChemicalIdentifierFullResponse(
                chemicalIdentifierFullResponseValue),
            _ when TryGetChemicalIdentifierHeaderResponse(
                out var chemicalIdentifierHeaderResponseValue) => onChemicalIdentifierHeaderResponse(
                chemicalIdentifierHeaderResponseValue),
            _ when TryGetChemicalIdentifierSynonymsResponse(
                out var chemicalIdentifierSynonymsResponseValue) => onChemicalIdentifierSynonymsResponse(
                chemicalIdentifierSynonymsResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(ChemicalIdentifierResponse)} holds no value.")
        };

    public void Match(Action<ChemicalIdentifierFullResponse> onChemicalIdentifierFullResponse,
        Action<ChemicalIdentifierHeaderResponse> onChemicalIdentifierHeaderResponse,
        Action<ChemicalIdentifierSynonymsResponse> onChemicalIdentifierSynonymsResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetChemicalIdentifierFullResponse(
            out var chemicalIdentifierFullResponseValue)) onChemicalIdentifierFullResponse(
            chemicalIdentifierFullResponseValue);
        else if (TryGetChemicalIdentifierHeaderResponse(
            out var chemicalIdentifierHeaderResponseValue)) onChemicalIdentifierHeaderResponse(
            chemicalIdentifierHeaderResponseValue);
        else if (TryGetChemicalIdentifierSynonymsResponse(
            out var chemicalIdentifierSynonymsResponseValue)) onChemicalIdentifierSynonymsResponse(
            chemicalIdentifierSynonymsResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ChemicalIdentifierResponse)} holds no value.");
    }

    public virtual bool Equals(ChemicalIdentifierResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetChemicalIdentifierFullResponse(out var value) => other.TryGetChemicalIdentifierFullResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalIdentifierHeaderResponse(
                out var value) => other.TryGetChemicalIdentifierHeaderResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalIdentifierSynonymsResponse(
                out var value) => other.TryGetChemicalIdentifierSynonymsResponse(out var otherValue)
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

        if (TryGetChemicalIdentifierFullResponse(out var chemicalIdentifierFullResponseValue))
        {
            hash.Add(0);
            hash.AddValue(chemicalIdentifierFullResponseValue);
        }
        else if (TryGetChemicalIdentifierHeaderResponse(out var chemicalIdentifierHeaderResponseValue))
        {
            hash.Add(1);
            hash.AddValue(chemicalIdentifierHeaderResponseValue);
        }
        else if (TryGetChemicalIdentifierSynonymsResponse(out var chemicalIdentifierSynonymsResponseValue))
        {
            hash.Add(2);
            hash.AddValue(chemicalIdentifierSynonymsResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ChemicalIdentifierResponseConverter : JsonConverter<ChemicalIdentifierResponse>
{
    public override ChemicalIdentifierResponse Read(ref Utf8JsonReader reader,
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
            "full" => ChemicalIdentifierResponse.ChemicalIdentifierFullResponse(
                root.Deserialize<ChemicalIdentifierFullResponse>(options)!),
            "header" => ChemicalIdentifierResponse.ChemicalIdentifierHeaderResponse(
                root.Deserialize<ChemicalIdentifierHeaderResponse>(options)!),
            "synonyms" => ChemicalIdentifierResponse.ChemicalIdentifierSynonymsResponse(
                root.Deserialize<ChemicalIdentifierSynonymsResponse>(options)!),
            _ => ChemicalIdentifierResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, ChemicalIdentifierResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetChemicalIdentifierFullResponse(out var chemicalIdentifierFullResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalIdentifierFullResponseValue, options);
        }
        else if (value.TryGetChemicalIdentifierHeaderResponse(out var chemicalIdentifierHeaderResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalIdentifierHeaderResponseValue, options);
        }
        else if (value.TryGetChemicalIdentifierSynonymsResponse(out var chemicalIdentifierSynonymsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalIdentifierSynonymsResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(ChemicalIdentifierResponse)} contains no valid value to serialize.");
        }
    }
}
