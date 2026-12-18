using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Exposure prediction row for search by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(IntakePredictionLookupProjectionResponseConverter))]
public record IntakePredictionLookupProjectionResponse
{
    private readonly Optional<IntakePredictionDetailResponse> _intakePredictionDetailResponseValue;

    private readonly Optional<IntakePredictionSeem3ConsensusPathTilesResponse> _intakePredictionSeem3ConsensusPathTilesResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private IntakePredictionLookupProjectionResponse(Optional<IntakePredictionDetailResponse> intakePredictionDetailResponseValue,
        Optional<IntakePredictionSeem3ConsensusPathTilesResponse> intakePredictionSeem3ConsensusPathTilesResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _intakePredictionDetailResponseValue = intakePredictionDetailResponseValue;
        _intakePredictionSeem3ConsensusPathTilesResponseValue = intakePredictionSeem3ConsensusPathTilesResponseValue;
        _unknownValue = unknownValue;
    }

    public static IntakePredictionLookupProjectionResponse IntakePredictionDetailResponse(IntakePredictionDetailResponse value) =>
        new(Optional<IntakePredictionDetailResponse>.Some(value), default, default);

    public static IntakePredictionLookupProjectionResponse IntakePredictionSeem3ConsensusPathTilesResponse(IntakePredictionSeem3ConsensusPathTilesResponse value) =>
        new(default, Optional<IntakePredictionSeem3ConsensusPathTilesResponse>.Some(value), default);

    internal static IntakePredictionLookupProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetIntakePredictionDetailResponse([NotNullWhen(true)] out IntakePredictionDetailResponse? value) =>
        _intakePredictionDetailResponseValue.TryGetValue(out value);

    public bool TryGetIntakePredictionSeem3ConsensusPathTilesResponse([NotNullWhen(true)] out IntakePredictionSeem3ConsensusPathTilesResponse? value) =>
        _intakePredictionSeem3ConsensusPathTilesResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator IntakePredictionLookupProjectionResponse(IntakePredictionDetailResponse value) =>
        IntakePredictionDetailResponse(value);

    public static implicit operator IntakePredictionLookupProjectionResponse(IntakePredictionSeem3ConsensusPathTilesResponse value) =>
        IntakePredictionSeem3ConsensusPathTilesResponse(value);

    public TResult Match<TResult>(Func<IntakePredictionDetailResponse, TResult> onIntakePredictionDetailResponse,
        Func<IntakePredictionSeem3ConsensusPathTilesResponse, TResult> onIntakePredictionSeem3ConsensusPathTilesResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetIntakePredictionDetailResponse(
                out var intakePredictionDetailResponseValue) => onIntakePredictionDetailResponse(
                intakePredictionDetailResponseValue),
            _ when TryGetIntakePredictionSeem3ConsensusPathTilesResponse(
                out var intakePredictionSeem3ConsensusPathTilesResponseValue) => onIntakePredictionSeem3ConsensusPathTilesResponse(
                intakePredictionSeem3ConsensusPathTilesResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(IntakePredictionLookupProjectionResponse)} holds no value.")
        };

    public void Match(Action<IntakePredictionDetailResponse> onIntakePredictionDetailResponse,
        Action<IntakePredictionSeem3ConsensusPathTilesResponse> onIntakePredictionSeem3ConsensusPathTilesResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetIntakePredictionDetailResponse(
            out var intakePredictionDetailResponseValue)) onIntakePredictionDetailResponse(
            intakePredictionDetailResponseValue);
        else if (TryGetIntakePredictionSeem3ConsensusPathTilesResponse(
            out var intakePredictionSeem3ConsensusPathTilesResponseValue)) onIntakePredictionSeem3ConsensusPathTilesResponse(
            intakePredictionSeem3ConsensusPathTilesResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(IntakePredictionLookupProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(IntakePredictionLookupProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetIntakePredictionDetailResponse(out var value) => other.TryGetIntakePredictionDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetIntakePredictionSeem3ConsensusPathTilesResponse(
                out var value) => other.TryGetIntakePredictionSeem3ConsensusPathTilesResponse(out var otherValue)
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

        if (TryGetIntakePredictionDetailResponse(out var intakePredictionDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(intakePredictionDetailResponseValue);
        }
        else if (TryGetIntakePredictionSeem3ConsensusPathTilesResponse(
            out var intakePredictionSeem3ConsensusPathTilesResponseValue))
        {
            hash.Add(1);
            hash.AddValue(intakePredictionSeem3ConsensusPathTilesResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class IntakePredictionLookupProjectionResponseConverter : JsonConverter<IntakePredictionLookupProjectionResponse>
{
    public override IntakePredictionLookupProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => IntakePredictionLookupProjectionResponse.IntakePredictionDetailResponse(
                root.Deserialize<IntakePredictionDetailResponse>(options)!),
            "seem3-consensus-path-tiles" => IntakePredictionLookupProjectionResponse.IntakePredictionSeem3ConsensusPathTilesResponse(
                root.Deserialize<IntakePredictionSeem3ConsensusPathTilesResponse>(options)!),
            _ => IntakePredictionLookupProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        IntakePredictionLookupProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetIntakePredictionDetailResponse(out var intakePredictionDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, intakePredictionDetailResponseValue, options);
        }
        else if (value.TryGetIntakePredictionSeem3ConsensusPathTilesResponse(
            out var intakePredictionSeem3ConsensusPathTilesResponseValue))
        {
            JsonSerializer.Serialize(writer, intakePredictionSeem3ConsensusPathTilesResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(IntakePredictionLookupProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
