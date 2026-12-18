using System;
using System.Collections.Generic;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.AnyOf;

[JsonConverter(typeof(ExposureIntakePredictionsResponseConverter))]
public record ExposureIntakePredictionsResponse
{
    private readonly Optional<IntakePredictionListResponse> _intakePredictionListResponseValue;

    private readonly Optional<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>> _listOfIntakePredictionSeem3ConsensusHistoResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ExposureIntakePredictionsResponse(Optional<IntakePredictionListResponse> intakePredictionListResponseValue,
        Optional<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>> listOfIntakePredictionSeem3ConsensusHistoResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _intakePredictionListResponseValue = intakePredictionListResponseValue;
        _listOfIntakePredictionSeem3ConsensusHistoResponseValue =
            listOfIntakePredictionSeem3ConsensusHistoResponseValue;
        _unknownValue = unknownValue;
    }

    public static ExposureIntakePredictionsResponse IntakePredictionListResponse(IntakePredictionListResponse value) =>
        new(Optional<IntakePredictionListResponse>.Some(value), default, default);

    public static ExposureIntakePredictionsResponse ListOfIntakePredictionSeem3ConsensusHistoResponse(IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse> value) =>
        new(default, Optional<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>>.Some(value), default);

    internal static ExposureIntakePredictionsResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetIntakePredictionListResponse([NotNullWhen(true)] out IntakePredictionListResponse? value) =>
        _intakePredictionListResponseValue.TryGetValue(out value);

    public bool TryGetListOfIntakePredictionSeem3ConsensusHistoResponse([NotNullWhen(true)] out IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>? value) =>
        _listOfIntakePredictionSeem3ConsensusHistoResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ExposureIntakePredictionsResponse(IntakePredictionListResponse value) =>
        IntakePredictionListResponse(value);

    public TResult Match<TResult>(Func<IntakePredictionListResponse, TResult> onIntakePredictionListResponse,
        Func<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>, TResult> onListOfIntakePredictionSeem3ConsensusHistoResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetIntakePredictionListResponse(
                out var intakePredictionListResponseValue) => onIntakePredictionListResponse(
                intakePredictionListResponseValue),
            _ when TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(
                out var listOfIntakePredictionSeem3ConsensusHistoResponseValue) => onListOfIntakePredictionSeem3ConsensusHistoResponse(
                listOfIntakePredictionSeem3ConsensusHistoResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(ExposureIntakePredictionsResponse)} holds no value.")
        };

    public void Match(Action<IntakePredictionListResponse> onIntakePredictionListResponse,
        Action<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>> onListOfIntakePredictionSeem3ConsensusHistoResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetIntakePredictionListResponse(
            out var intakePredictionListResponseValue)) onIntakePredictionListResponse(
            intakePredictionListResponseValue);
        else if (TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(
            out var listOfIntakePredictionSeem3ConsensusHistoResponseValue)) onListOfIntakePredictionSeem3ConsensusHistoResponse(
            listOfIntakePredictionSeem3ConsensusHistoResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ExposureIntakePredictionsResponse)} holds no value.");
    }

    public virtual bool Equals(ExposureIntakePredictionsResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetIntakePredictionListResponse(out var value) => other.TryGetIntakePredictionListResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(
                out var value) => other.TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(out var otherValue)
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

        if (TryGetIntakePredictionListResponse(out var intakePredictionListResponseValue))
        {
            hash.Add(0);
            hash.AddValue(intakePredictionListResponseValue);
        }
        else if (TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(
            out var listOfIntakePredictionSeem3ConsensusHistoResponseValue))
        {
            hash.Add(1);
            hash.AddValue(listOfIntakePredictionSeem3ConsensusHistoResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ExposureIntakePredictionsResponseConverter : JsonConverter<ExposureIntakePredictionsResponse>
{
    public override ExposureIntakePredictionsResponse Read(ref Utf8JsonReader reader,
        Type typeToConvert,
        JsonSerializerOptions options)
    {
        using var doc = JsonDocument.ParseValue(ref reader);
        var root = doc.RootElement;
        if (JsonSerializer.TryDeserialize<IntakePredictionListResponse>(
            root,
            options,
            out var intakePredictionListResponseValue))
        {
            return ExposureIntakePredictionsResponse.IntakePredictionListResponse(intakePredictionListResponseValue);
        }
        if (JsonSerializer.TryDeserialize<IReadOnlyList<IntakePredictionSeem3ConsensusHistoResponse>>(
            root,
            options,
            out var listOfIntakePredictionSeem3ConsensusHistoResponseValue))
        {
            return ExposureIntakePredictionsResponse.ListOfIntakePredictionSeem3ConsensusHistoResponse(
                listOfIntakePredictionSeem3ConsensusHistoResponseValue);
        }
        return ExposureIntakePredictionsResponse.Unknown(root);
    }

    public override void Write(Utf8JsonWriter writer,
        ExposureIntakePredictionsResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetIntakePredictionListResponse(out var intakePredictionListResponseValue))
        {
            JsonSerializer.Serialize(writer, intakePredictionListResponseValue, options);
        }
        else if (value.TryGetListOfIntakePredictionSeem3ConsensusHistoResponse(
            out var listOfIntakePredictionSeem3ConsensusHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, listOfIntakePredictionSeem3ConsensusHistoResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(ExposureIntakePredictionsResponse)} contains no valid value to serialize.");
        }
    }
}
