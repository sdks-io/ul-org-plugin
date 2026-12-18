using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

[JsonConverter(typeof(ChemicalCollectionCatalogArrayResponseConverter))]
public record ChemicalCollectionCatalogArrayResponse
{
    private readonly Optional<ChemicalCollectionCatalogStandardResponse> _chemicalCollectionCatalogStandardResponseValue;

    private readonly Optional<ChemicalCollectionCatalogFullResponse> _chemicalCollectionCatalogFullResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorChmColsHistoResponse> _chemicalCollectionNavigatorChmColsHistoResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorChmColsResponse> _chemicalCollectionNavigatorChmColsResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorExpColsResponse> _chemicalCollectionNavigatorExpColsResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorExpColsHistoResponse> _chemicalCollectionNavigatorExpColsHistoResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorExpThmbResponse> _chemicalCollectionNavigatorExpThmbResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorHzdColsHistoResponse> _chemicalCollectionNavigatorHzdColsHistoResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorHzdColsResponse> _chemicalCollectionNavigatorHzdColsResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorHzdThmbResponse> _chemicalCollectionNavigatorHzdThmbResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorTkColsHistoResponse> _chemicalCollectionNavigatorTkColsHistoResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorTkColsResponse> _chemicalCollectionNavigatorTkColsResponseValue;

    private readonly Optional<ChemicalCollectionNavigatorTkThmbResponse> _chemicalCollectionNavigatorTkThmbResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ChemicalCollectionCatalogArrayResponse(Optional<ChemicalCollectionCatalogStandardResponse> chemicalCollectionCatalogStandardResponseValue,
        Optional<ChemicalCollectionCatalogFullResponse> chemicalCollectionCatalogFullResponseValue,
        Optional<ChemicalCollectionNavigatorChmColsHistoResponse> chemicalCollectionNavigatorChmColsHistoResponseValue,
        Optional<ChemicalCollectionNavigatorChmColsResponse> chemicalCollectionNavigatorChmColsResponseValue,
        Optional<ChemicalCollectionNavigatorExpColsResponse> chemicalCollectionNavigatorExpColsResponseValue,
        Optional<ChemicalCollectionNavigatorExpColsHistoResponse> chemicalCollectionNavigatorExpColsHistoResponseValue,
        Optional<ChemicalCollectionNavigatorExpThmbResponse> chemicalCollectionNavigatorExpThmbResponseValue,
        Optional<ChemicalCollectionNavigatorHzdColsHistoResponse> chemicalCollectionNavigatorHzdColsHistoResponseValue,
        Optional<ChemicalCollectionNavigatorHzdColsResponse> chemicalCollectionNavigatorHzdColsResponseValue,
        Optional<ChemicalCollectionNavigatorHzdThmbResponse> chemicalCollectionNavigatorHzdThmbResponseValue,
        Optional<ChemicalCollectionNavigatorTkColsHistoResponse> chemicalCollectionNavigatorTkColsHistoResponseValue,
        Optional<ChemicalCollectionNavigatorTkColsResponse> chemicalCollectionNavigatorTkColsResponseValue,
        Optional<ChemicalCollectionNavigatorTkThmbResponse> chemicalCollectionNavigatorTkThmbResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _chemicalCollectionCatalogStandardResponseValue = chemicalCollectionCatalogStandardResponseValue;
        _chemicalCollectionCatalogFullResponseValue = chemicalCollectionCatalogFullResponseValue;
        _chemicalCollectionNavigatorChmColsHistoResponseValue = chemicalCollectionNavigatorChmColsHistoResponseValue;
        _chemicalCollectionNavigatorChmColsResponseValue = chemicalCollectionNavigatorChmColsResponseValue;
        _chemicalCollectionNavigatorExpColsResponseValue = chemicalCollectionNavigatorExpColsResponseValue;
        _chemicalCollectionNavigatorExpColsHistoResponseValue = chemicalCollectionNavigatorExpColsHistoResponseValue;
        _chemicalCollectionNavigatorExpThmbResponseValue = chemicalCollectionNavigatorExpThmbResponseValue;
        _chemicalCollectionNavigatorHzdColsHistoResponseValue = chemicalCollectionNavigatorHzdColsHistoResponseValue;
        _chemicalCollectionNavigatorHzdColsResponseValue = chemicalCollectionNavigatorHzdColsResponseValue;
        _chemicalCollectionNavigatorHzdThmbResponseValue = chemicalCollectionNavigatorHzdThmbResponseValue;
        _chemicalCollectionNavigatorTkColsHistoResponseValue = chemicalCollectionNavigatorTkColsHistoResponseValue;
        _chemicalCollectionNavigatorTkColsResponseValue = chemicalCollectionNavigatorTkColsResponseValue;
        _chemicalCollectionNavigatorTkThmbResponseValue = chemicalCollectionNavigatorTkThmbResponseValue;
        _unknownValue = unknownValue;
    }

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionCatalogStandardResponse(ChemicalCollectionCatalogStandardResponse value) =>
        new(
            Optional<ChemicalCollectionCatalogStandardResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionCatalogFullResponse(ChemicalCollectionCatalogFullResponse value) =>
        new(
            default,
            Optional<ChemicalCollectionCatalogFullResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorChmColsHistoResponse(ChemicalCollectionNavigatorChmColsHistoResponse value) =>
        new(
            default,
            default,
            Optional<ChemicalCollectionNavigatorChmColsHistoResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorChmColsResponse(ChemicalCollectionNavigatorChmColsResponse value) =>
        new(
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorChmColsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorExpColsResponse(ChemicalCollectionNavigatorExpColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorExpColsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorExpColsHistoResponse(ChemicalCollectionNavigatorExpColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorExpColsHistoResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorExpThmbResponse(ChemicalCollectionNavigatorExpThmbResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorExpThmbResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorHzdColsHistoResponse(ChemicalCollectionNavigatorHzdColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorHzdColsHistoResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorHzdColsResponse(ChemicalCollectionNavigatorHzdColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorHzdColsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorHzdThmbResponse(ChemicalCollectionNavigatorHzdThmbResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorHzdThmbResponse>.Some(value),
            default,
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorTkColsHistoResponse(ChemicalCollectionNavigatorTkColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorTkColsHistoResponse>.Some(value),
            default,
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorTkColsResponse(ChemicalCollectionNavigatorTkColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorTkColsResponse>.Some(value),
            default,
            default);

    public static ChemicalCollectionCatalogArrayResponse ChemicalCollectionNavigatorTkThmbResponse(ChemicalCollectionNavigatorTkThmbResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<ChemicalCollectionNavigatorTkThmbResponse>.Some(value),
            default);

    internal static ChemicalCollectionCatalogArrayResponse Unknown(JsonElement value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetChemicalCollectionCatalogStandardResponse([NotNullWhen(true)] out ChemicalCollectionCatalogStandardResponse? value) =>
        _chemicalCollectionCatalogStandardResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionCatalogFullResponse([NotNullWhen(true)] out ChemicalCollectionCatalogFullResponse? value) =>
        _chemicalCollectionCatalogFullResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorChmColsHistoResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorChmColsHistoResponse? value) =>
        _chemicalCollectionNavigatorChmColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorChmColsResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorChmColsResponse? value) =>
        _chemicalCollectionNavigatorChmColsResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorExpColsResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorExpColsResponse? value) =>
        _chemicalCollectionNavigatorExpColsResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorExpColsHistoResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorExpColsHistoResponse? value) =>
        _chemicalCollectionNavigatorExpColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorExpThmbResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorExpThmbResponse? value) =>
        _chemicalCollectionNavigatorExpThmbResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorHzdColsHistoResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorHzdColsHistoResponse? value) =>
        _chemicalCollectionNavigatorHzdColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorHzdColsResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorHzdColsResponse? value) =>
        _chemicalCollectionNavigatorHzdColsResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorHzdThmbResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorHzdThmbResponse? value) =>
        _chemicalCollectionNavigatorHzdThmbResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorTkColsHistoResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorTkColsHistoResponse? value) =>
        _chemicalCollectionNavigatorTkColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorTkColsResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorTkColsResponse? value) =>
        _chemicalCollectionNavigatorTkColsResponseValue.TryGetValue(out value);

    public bool TryGetChemicalCollectionNavigatorTkThmbResponse([NotNullWhen(true)] out ChemicalCollectionNavigatorTkThmbResponse? value) =>
        _chemicalCollectionNavigatorTkThmbResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionCatalogStandardResponse value) =>
        ChemicalCollectionCatalogStandardResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionCatalogFullResponse value) =>
        ChemicalCollectionCatalogFullResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorChmColsHistoResponse value) =>
        ChemicalCollectionNavigatorChmColsHistoResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorChmColsResponse value) =>
        ChemicalCollectionNavigatorChmColsResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorExpColsResponse value) =>
        ChemicalCollectionNavigatorExpColsResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorExpColsHistoResponse value) =>
        ChemicalCollectionNavigatorExpColsHistoResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorExpThmbResponse value) =>
        ChemicalCollectionNavigatorExpThmbResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorHzdColsHistoResponse value) =>
        ChemicalCollectionNavigatorHzdColsHistoResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorHzdColsResponse value) =>
        ChemicalCollectionNavigatorHzdColsResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorHzdThmbResponse value) =>
        ChemicalCollectionNavigatorHzdThmbResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorTkColsHistoResponse value) =>
        ChemicalCollectionNavigatorTkColsHistoResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorTkColsResponse value) =>
        ChemicalCollectionNavigatorTkColsResponse(value);

    public static implicit operator ChemicalCollectionCatalogArrayResponse(ChemicalCollectionNavigatorTkThmbResponse value) =>
        ChemicalCollectionNavigatorTkThmbResponse(value);

    public TResult Match<TResult>(Func<ChemicalCollectionCatalogStandardResponse, TResult> onChemicalCollectionCatalogStandardResponse,
        Func<ChemicalCollectionCatalogFullResponse, TResult> onChemicalCollectionCatalogFullResponse,
        Func<ChemicalCollectionNavigatorChmColsHistoResponse, TResult> onChemicalCollectionNavigatorChmColsHistoResponse,
        Func<ChemicalCollectionNavigatorChmColsResponse, TResult> onChemicalCollectionNavigatorChmColsResponse,
        Func<ChemicalCollectionNavigatorExpColsResponse, TResult> onChemicalCollectionNavigatorExpColsResponse,
        Func<ChemicalCollectionNavigatorExpColsHistoResponse, TResult> onChemicalCollectionNavigatorExpColsHistoResponse,
        Func<ChemicalCollectionNavigatorExpThmbResponse, TResult> onChemicalCollectionNavigatorExpThmbResponse,
        Func<ChemicalCollectionNavigatorHzdColsHistoResponse, TResult> onChemicalCollectionNavigatorHzdColsHistoResponse,
        Func<ChemicalCollectionNavigatorHzdColsResponse, TResult> onChemicalCollectionNavigatorHzdColsResponse,
        Func<ChemicalCollectionNavigatorHzdThmbResponse, TResult> onChemicalCollectionNavigatorHzdThmbResponse,
        Func<ChemicalCollectionNavigatorTkColsHistoResponse, TResult> onChemicalCollectionNavigatorTkColsHistoResponse,
        Func<ChemicalCollectionNavigatorTkColsResponse, TResult> onChemicalCollectionNavigatorTkColsResponse,
        Func<ChemicalCollectionNavigatorTkThmbResponse, TResult> onChemicalCollectionNavigatorTkThmbResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetChemicalCollectionCatalogStandardResponse(
                out var chemicalCollectionCatalogStandardResponseValue) => onChemicalCollectionCatalogStandardResponse(
                chemicalCollectionCatalogStandardResponseValue),
            _ when TryGetChemicalCollectionCatalogFullResponse(
                out var chemicalCollectionCatalogFullResponseValue) => onChemicalCollectionCatalogFullResponse(
                chemicalCollectionCatalogFullResponseValue),
            _ when TryGetChemicalCollectionNavigatorChmColsHistoResponse(
                out var chemicalCollectionNavigatorChmColsHistoResponseValue) => onChemicalCollectionNavigatorChmColsHistoResponse(
                chemicalCollectionNavigatorChmColsHistoResponseValue),
            _ when TryGetChemicalCollectionNavigatorChmColsResponse(
                out var chemicalCollectionNavigatorChmColsResponseValue) => onChemicalCollectionNavigatorChmColsResponse(
                chemicalCollectionNavigatorChmColsResponseValue),
            _ when TryGetChemicalCollectionNavigatorExpColsResponse(
                out var chemicalCollectionNavigatorExpColsResponseValue) => onChemicalCollectionNavigatorExpColsResponse(
                chemicalCollectionNavigatorExpColsResponseValue),
            _ when TryGetChemicalCollectionNavigatorExpColsHistoResponse(
                out var chemicalCollectionNavigatorExpColsHistoResponseValue) => onChemicalCollectionNavigatorExpColsHistoResponse(
                chemicalCollectionNavigatorExpColsHistoResponseValue),
            _ when TryGetChemicalCollectionNavigatorExpThmbResponse(
                out var chemicalCollectionNavigatorExpThmbResponseValue) => onChemicalCollectionNavigatorExpThmbResponse(
                chemicalCollectionNavigatorExpThmbResponseValue),
            _ when TryGetChemicalCollectionNavigatorHzdColsHistoResponse(
                out var chemicalCollectionNavigatorHzdColsHistoResponseValue) => onChemicalCollectionNavigatorHzdColsHistoResponse(
                chemicalCollectionNavigatorHzdColsHistoResponseValue),
            _ when TryGetChemicalCollectionNavigatorHzdColsResponse(
                out var chemicalCollectionNavigatorHzdColsResponseValue) => onChemicalCollectionNavigatorHzdColsResponse(
                chemicalCollectionNavigatorHzdColsResponseValue),
            _ when TryGetChemicalCollectionNavigatorHzdThmbResponse(
                out var chemicalCollectionNavigatorHzdThmbResponseValue) => onChemicalCollectionNavigatorHzdThmbResponse(
                chemicalCollectionNavigatorHzdThmbResponseValue),
            _ when TryGetChemicalCollectionNavigatorTkColsHistoResponse(
                out var chemicalCollectionNavigatorTkColsHistoResponseValue) => onChemicalCollectionNavigatorTkColsHistoResponse(
                chemicalCollectionNavigatorTkColsHistoResponseValue),
            _ when TryGetChemicalCollectionNavigatorTkColsResponse(
                out var chemicalCollectionNavigatorTkColsResponseValue) => onChemicalCollectionNavigatorTkColsResponse(
                chemicalCollectionNavigatorTkColsResponseValue),
            _ when TryGetChemicalCollectionNavigatorTkThmbResponse(
                out var chemicalCollectionNavigatorTkThmbResponseValue) => onChemicalCollectionNavigatorTkThmbResponse(
                chemicalCollectionNavigatorTkThmbResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(ChemicalCollectionCatalogArrayResponse)} holds no value.")
        };

    public void Match(Action<ChemicalCollectionCatalogStandardResponse> onChemicalCollectionCatalogStandardResponse,
        Action<ChemicalCollectionCatalogFullResponse> onChemicalCollectionCatalogFullResponse,
        Action<ChemicalCollectionNavigatorChmColsHistoResponse> onChemicalCollectionNavigatorChmColsHistoResponse,
        Action<ChemicalCollectionNavigatorChmColsResponse> onChemicalCollectionNavigatorChmColsResponse,
        Action<ChemicalCollectionNavigatorExpColsResponse> onChemicalCollectionNavigatorExpColsResponse,
        Action<ChemicalCollectionNavigatorExpColsHistoResponse> onChemicalCollectionNavigatorExpColsHistoResponse,
        Action<ChemicalCollectionNavigatorExpThmbResponse> onChemicalCollectionNavigatorExpThmbResponse,
        Action<ChemicalCollectionNavigatorHzdColsHistoResponse> onChemicalCollectionNavigatorHzdColsHistoResponse,
        Action<ChemicalCollectionNavigatorHzdColsResponse> onChemicalCollectionNavigatorHzdColsResponse,
        Action<ChemicalCollectionNavigatorHzdThmbResponse> onChemicalCollectionNavigatorHzdThmbResponse,
        Action<ChemicalCollectionNavigatorTkColsHistoResponse> onChemicalCollectionNavigatorTkColsHistoResponse,
        Action<ChemicalCollectionNavigatorTkColsResponse> onChemicalCollectionNavigatorTkColsResponse,
        Action<ChemicalCollectionNavigatorTkThmbResponse> onChemicalCollectionNavigatorTkThmbResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetChemicalCollectionCatalogStandardResponse(
            out var chemicalCollectionCatalogStandardResponseValue)) onChemicalCollectionCatalogStandardResponse(
            chemicalCollectionCatalogStandardResponseValue);
        else if (TryGetChemicalCollectionCatalogFullResponse(
            out var chemicalCollectionCatalogFullResponseValue)) onChemicalCollectionCatalogFullResponse(
            chemicalCollectionCatalogFullResponseValue);
        else if (TryGetChemicalCollectionNavigatorChmColsHistoResponse(
            out var chemicalCollectionNavigatorChmColsHistoResponseValue)) onChemicalCollectionNavigatorChmColsHistoResponse(
            chemicalCollectionNavigatorChmColsHistoResponseValue);
        else if (TryGetChemicalCollectionNavigatorChmColsResponse(
            out var chemicalCollectionNavigatorChmColsResponseValue)) onChemicalCollectionNavigatorChmColsResponse(
            chemicalCollectionNavigatorChmColsResponseValue);
        else if (TryGetChemicalCollectionNavigatorExpColsResponse(
            out var chemicalCollectionNavigatorExpColsResponseValue)) onChemicalCollectionNavigatorExpColsResponse(
            chemicalCollectionNavigatorExpColsResponseValue);
        else if (TryGetChemicalCollectionNavigatorExpColsHistoResponse(
            out var chemicalCollectionNavigatorExpColsHistoResponseValue)) onChemicalCollectionNavigatorExpColsHistoResponse(
            chemicalCollectionNavigatorExpColsHistoResponseValue);
        else if (TryGetChemicalCollectionNavigatorExpThmbResponse(
            out var chemicalCollectionNavigatorExpThmbResponseValue)) onChemicalCollectionNavigatorExpThmbResponse(
            chemicalCollectionNavigatorExpThmbResponseValue);
        else if (TryGetChemicalCollectionNavigatorHzdColsHistoResponse(
            out var chemicalCollectionNavigatorHzdColsHistoResponseValue)) onChemicalCollectionNavigatorHzdColsHistoResponse(
            chemicalCollectionNavigatorHzdColsHistoResponseValue);
        else if (TryGetChemicalCollectionNavigatorHzdColsResponse(
            out var chemicalCollectionNavigatorHzdColsResponseValue)) onChemicalCollectionNavigatorHzdColsResponse(
            chemicalCollectionNavigatorHzdColsResponseValue);
        else if (TryGetChemicalCollectionNavigatorHzdThmbResponse(
            out var chemicalCollectionNavigatorHzdThmbResponseValue)) onChemicalCollectionNavigatorHzdThmbResponse(
            chemicalCollectionNavigatorHzdThmbResponseValue);
        else if (TryGetChemicalCollectionNavigatorTkColsHistoResponse(
            out var chemicalCollectionNavigatorTkColsHistoResponseValue)) onChemicalCollectionNavigatorTkColsHistoResponse(
            chemicalCollectionNavigatorTkColsHistoResponseValue);
        else if (TryGetChemicalCollectionNavigatorTkColsResponse(
            out var chemicalCollectionNavigatorTkColsResponseValue)) onChemicalCollectionNavigatorTkColsResponse(
            chemicalCollectionNavigatorTkColsResponseValue);
        else if (TryGetChemicalCollectionNavigatorTkThmbResponse(
            out var chemicalCollectionNavigatorTkThmbResponseValue)) onChemicalCollectionNavigatorTkThmbResponse(
            chemicalCollectionNavigatorTkThmbResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ChemicalCollectionCatalogArrayResponse)} holds no value.");
    }

    public virtual bool Equals(ChemicalCollectionCatalogArrayResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetChemicalCollectionCatalogStandardResponse(
                out var value) => other.TryGetChemicalCollectionCatalogStandardResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionCatalogFullResponse(
                out var value) => other.TryGetChemicalCollectionCatalogFullResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorChmColsHistoResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorChmColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorChmColsResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorChmColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorExpColsResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorExpColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorExpColsHistoResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorExpColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorExpThmbResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorExpThmbResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorHzdColsHistoResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorHzdColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorHzdColsResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorHzdColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorHzdThmbResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorHzdThmbResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorTkColsHistoResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorTkColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorTkColsResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorTkColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetChemicalCollectionNavigatorTkThmbResponse(
                out var value) => other.TryGetChemicalCollectionNavigatorTkThmbResponse(out var otherValue)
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

        if (TryGetChemicalCollectionCatalogStandardResponse(out var chemicalCollectionCatalogStandardResponseValue))
        {
            hash.Add(0);
            hash.AddValue(chemicalCollectionCatalogStandardResponseValue);
        }
        else if (TryGetChemicalCollectionCatalogFullResponse(out var chemicalCollectionCatalogFullResponseValue))
        {
            hash.Add(1);
            hash.AddValue(chemicalCollectionCatalogFullResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorChmColsHistoResponse(
            out var chemicalCollectionNavigatorChmColsHistoResponseValue))
        {
            hash.Add(2);
            hash.AddValue(chemicalCollectionNavigatorChmColsHistoResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorChmColsResponse(
            out var chemicalCollectionNavigatorChmColsResponseValue))
        {
            hash.Add(3);
            hash.AddValue(chemicalCollectionNavigatorChmColsResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorExpColsResponse(
            out var chemicalCollectionNavigatorExpColsResponseValue))
        {
            hash.Add(4);
            hash.AddValue(chemicalCollectionNavigatorExpColsResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorExpColsHistoResponse(
            out var chemicalCollectionNavigatorExpColsHistoResponseValue))
        {
            hash.Add(5);
            hash.AddValue(chemicalCollectionNavigatorExpColsHistoResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorExpThmbResponse(
            out var chemicalCollectionNavigatorExpThmbResponseValue))
        {
            hash.Add(6);
            hash.AddValue(chemicalCollectionNavigatorExpThmbResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorHzdColsHistoResponse(
            out var chemicalCollectionNavigatorHzdColsHistoResponseValue))
        {
            hash.Add(7);
            hash.AddValue(chemicalCollectionNavigatorHzdColsHistoResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorHzdColsResponse(
            out var chemicalCollectionNavigatorHzdColsResponseValue))
        {
            hash.Add(8);
            hash.AddValue(chemicalCollectionNavigatorHzdColsResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorHzdThmbResponse(
            out var chemicalCollectionNavigatorHzdThmbResponseValue))
        {
            hash.Add(9);
            hash.AddValue(chemicalCollectionNavigatorHzdThmbResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorTkColsHistoResponse(
            out var chemicalCollectionNavigatorTkColsHistoResponseValue))
        {
            hash.Add(10);
            hash.AddValue(chemicalCollectionNavigatorTkColsHistoResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorTkColsResponse(
            out var chemicalCollectionNavigatorTkColsResponseValue))
        {
            hash.Add(11);
            hash.AddValue(chemicalCollectionNavigatorTkColsResponseValue);
        }
        else if (TryGetChemicalCollectionNavigatorTkThmbResponse(
            out var chemicalCollectionNavigatorTkThmbResponseValue))
        {
            hash.Add(12);
            hash.AddValue(chemicalCollectionNavigatorTkThmbResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(13);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ChemicalCollectionCatalogArrayResponseConverter : JsonConverter<ChemicalCollectionCatalogArrayResponse>
{
    public override ChemicalCollectionCatalogArrayResponse Read(ref Utf8JsonReader reader,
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
            "standard" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionCatalogStandardResponse(
                root.Deserialize<ChemicalCollectionCatalogStandardResponse>(options)!),
            "full" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionCatalogFullResponse(
                root.Deserialize<ChemicalCollectionCatalogFullResponse>(options)!),
            "cipher-chm-cols-histo" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorChmColsHistoResponse(
                root.Deserialize<ChemicalCollectionNavigatorChmColsHistoResponse>(options)!),
            "cipher-chm-cols" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorChmColsResponse(
                root.Deserialize<ChemicalCollectionNavigatorChmColsResponse>(options)!),
            "cipher-exp-cols" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorExpColsResponse(
                root.Deserialize<ChemicalCollectionNavigatorExpColsResponse>(options)!),
            "cipher-exp-cols-histo" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorExpColsHistoResponse(
                root.Deserialize<ChemicalCollectionNavigatorExpColsHistoResponse>(options)!),
            "cipher-exp-thmb" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorExpThmbResponse(
                root.Deserialize<ChemicalCollectionNavigatorExpThmbResponse>(options)!),
            "cipher-hzd-cols-histo" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorHzdColsHistoResponse(
                root.Deserialize<ChemicalCollectionNavigatorHzdColsHistoResponse>(options)!),
            "cipher-hzd-cols" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorHzdColsResponse(
                root.Deserialize<ChemicalCollectionNavigatorHzdColsResponse>(options)!),
            "cipher-hzd-thmb" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorHzdThmbResponse(
                root.Deserialize<ChemicalCollectionNavigatorHzdThmbResponse>(options)!),
            "cipher-tk-cols-histo" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorTkColsHistoResponse(
                root.Deserialize<ChemicalCollectionNavigatorTkColsHistoResponse>(options)!),
            "cipher-tk-cols" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorTkColsResponse(
                root.Deserialize<ChemicalCollectionNavigatorTkColsResponse>(options)!),
            "cipher-tk-thmb" => ChemicalCollectionCatalogArrayResponse.ChemicalCollectionNavigatorTkThmbResponse(
                root.Deserialize<ChemicalCollectionNavigatorTkThmbResponse>(options)!),
            _ => ChemicalCollectionCatalogArrayResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        ChemicalCollectionCatalogArrayResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetChemicalCollectionCatalogStandardResponse(
            out var chemicalCollectionCatalogStandardResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionCatalogStandardResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionCatalogFullResponse(out var chemicalCollectionCatalogFullResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionCatalogFullResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorChmColsHistoResponse(
            out var chemicalCollectionNavigatorChmColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorChmColsHistoResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorChmColsResponse(
            out var chemicalCollectionNavigatorChmColsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorChmColsResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorExpColsResponse(
            out var chemicalCollectionNavigatorExpColsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorExpColsResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorExpColsHistoResponse(
            out var chemicalCollectionNavigatorExpColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorExpColsHistoResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorExpThmbResponse(
            out var chemicalCollectionNavigatorExpThmbResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorExpThmbResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorHzdColsHistoResponse(
            out var chemicalCollectionNavigatorHzdColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorHzdColsHistoResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorHzdColsResponse(
            out var chemicalCollectionNavigatorHzdColsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorHzdColsResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorHzdThmbResponse(
            out var chemicalCollectionNavigatorHzdThmbResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorHzdThmbResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorTkColsHistoResponse(
            out var chemicalCollectionNavigatorTkColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorTkColsHistoResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorTkColsResponse(
            out var chemicalCollectionNavigatorTkColsResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorTkColsResponseValue, options);
        }
        else if (value.TryGetChemicalCollectionNavigatorTkThmbResponse(
            out var chemicalCollectionNavigatorTkThmbResponseValue))
        {
            JsonSerializer.Serialize(writer, chemicalCollectionNavigatorTkThmbResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(ChemicalCollectionCatalogArrayResponse)} contains no valid value to serialize.");
        }
    }
}
