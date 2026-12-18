using System;
using System.Collections.Generic;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Models.OneOf;

namespace ChemicalInsightsApi.Models.AnyOf;

[JsonConverter(typeof(ChemicalCollectionsResponseConverter))]
public record ChemicalCollectionsResponse
{
    private readonly Optional<ChemicalCollectionListResponse> _chemicalCollectionListResponseValue;

    private readonly Optional<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>> _listOfChemicalCollectionCatalogArrayResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ChemicalCollectionsResponse(Optional<ChemicalCollectionListResponse> chemicalCollectionListResponseValue,
        Optional<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>> listOfChemicalCollectionCatalogArrayResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _chemicalCollectionListResponseValue = chemicalCollectionListResponseValue;
        _listOfChemicalCollectionCatalogArrayResponseValue = listOfChemicalCollectionCatalogArrayResponseValue;
        _unknownValue = unknownValue;
    }

    public static ChemicalCollectionsResponse ChemicalCollectionListResponse(ChemicalCollectionListResponse value) =>
        new(Optional<ChemicalCollectionListResponse>.Some(value), default, default);

    public static ChemicalCollectionsResponse ListOfChemicalCollectionCatalogArrayResponse(IReadOnlyList<ChemicalCollectionCatalogArrayResponse> value) =>
        new(default, Optional<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>>.Some(value), default);

    internal static ChemicalCollectionsResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetChemicalCollectionListResponse([NotNullWhen(true)] out ChemicalCollectionListResponse? value) =>
        _chemicalCollectionListResponseValue.TryGetValue(out value);

    public bool TryGetListOfChemicalCollectionCatalogArrayResponse([NotNullWhen(true)] out IReadOnlyList<ChemicalCollectionCatalogArrayResponse>? value) =>
        _listOfChemicalCollectionCatalogArrayResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ChemicalCollectionsResponse(ChemicalCollectionListResponse value) =>
        ChemicalCollectionListResponse(value);

    public TResult Match<TResult>(Func<ChemicalCollectionListResponse, TResult> onChemicalCollectionListResponse,
        Func<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>, TResult> onListOfChemicalCollectionCatalogArrayResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetChemicalCollectionListResponse(
                out var chemicalCollectionListResponseValue) => onChemicalCollectionListResponse(
                chemicalCollectionListResponseValue),
            _ when TryGetListOfChemicalCollectionCatalogArrayResponse(
                out var listOfChemicalCollectionCatalogArrayResponseValue) => onListOfChemicalCollectionCatalogArrayResponse(
                listOfChemicalCollectionCatalogArrayResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(ChemicalCollectionsResponse)} holds no value.")
        };

    public void Match(Action<ChemicalCollectionListResponse> onChemicalCollectionListResponse,
        Action<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>> onListOfChemicalCollectionCatalogArrayResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetChemicalCollectionListResponse(
            out var chemicalCollectionListResponseValue)) onChemicalCollectionListResponse(
            chemicalCollectionListResponseValue);
        else if (TryGetListOfChemicalCollectionCatalogArrayResponse(
            out var listOfChemicalCollectionCatalogArrayResponseValue)) onListOfChemicalCollectionCatalogArrayResponse(
            listOfChemicalCollectionCatalogArrayResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ChemicalCollectionsResponse)} holds no value.");
    }

    public virtual bool Equals(ChemicalCollectionsResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetChemicalCollectionListResponse(out var value) => other.TryGetChemicalCollectionListResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetListOfChemicalCollectionCatalogArrayResponse(
                out var value) => other.TryGetListOfChemicalCollectionCatalogArrayResponse(out var otherValue)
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

        if (TryGetChemicalCollectionListResponse(out var chemicalCollectionListResponseValue))
        {
            hash.Add(0);
            hash.AddValue(chemicalCollectionListResponseValue);
        }
        else if (TryGetListOfChemicalCollectionCatalogArrayResponse(
            out var listOfChemicalCollectionCatalogArrayResponseValue))
        {
            hash.Add(1);
            hash.AddValue(listOfChemicalCollectionCatalogArrayResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ChemicalCollectionsResponseConverter : JsonConverter<ChemicalCollectionsResponse>
{
    public override ChemicalCollectionsResponse Read(ref Utf8JsonReader reader,
        Type typeToConvert,
        JsonSerializerOptions options)
    {
        using var doc = JsonDocument.ParseValue(ref reader);
        var root = doc.RootElement;
        if (JsonSerializer.TryDeserialize<ChemicalCollectionListResponse>(
            root,
            options,
            out var chemicalCollectionListResponseValue))
        {
            return ChemicalCollectionsResponse.ChemicalCollectionListResponse(chemicalCollectionListResponseValue);
        }
        if (JsonSerializer.TryDeserialize<IReadOnlyList<ChemicalCollectionCatalogArrayResponse>>(
            root,
            options,
            out var listOfChemicalCollectionCatalogArrayResponseValue))
        {
            return ChemicalCollectionsResponse.ListOfChemicalCollectionCatalogArrayResponse(
                listOfChemicalCollectionCatalogArrayResponseValue);
        }
        return ChemicalCollectionsResponse.Unknown(root);
    }

    public override void Write(Utf8JsonWriter writer, ChemicalCollectionsResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetChemicalCollectionListResponse(out var chemicalCollectionListResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionListResponseValue, options);
        }
        else if (value.TryGetListOfChemicalCollectionCatalogArrayResponse(
            out var listOfChemicalCollectionCatalogArrayResponseValue))
        {
            JsonSerializer.Serialize(writer, listOfChemicalCollectionCatalogArrayResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(ChemicalCollectionsResponse)} contains no valid value to serialize.");
        }
    }
}
