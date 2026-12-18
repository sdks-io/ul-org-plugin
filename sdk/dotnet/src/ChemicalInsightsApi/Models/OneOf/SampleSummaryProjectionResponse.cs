using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Sample summary row search by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(SampleSummaryProjectionResponseConverter))]
public record SampleSummaryProjectionResponse
{
    private readonly Optional<SampleSummaryDetailResponse> _sampleSummaryDetailResponseValue;

    private readonly Optional<SampleSummaryNavigatorPlotResponse> _sampleSummaryNavigatorPlotResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private SampleSummaryProjectionResponse(Optional<SampleSummaryDetailResponse> sampleSummaryDetailResponseValue,
        Optional<SampleSummaryNavigatorPlotResponse> sampleSummaryNavigatorPlotResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _sampleSummaryDetailResponseValue = sampleSummaryDetailResponseValue;
        _sampleSummaryNavigatorPlotResponseValue = sampleSummaryNavigatorPlotResponseValue;
        _unknownValue = unknownValue;
    }

    public static SampleSummaryProjectionResponse SampleSummaryDetailResponse(SampleSummaryDetailResponse value) =>
        new(Optional<SampleSummaryDetailResponse>.Some(value), default, default);

    public static SampleSummaryProjectionResponse SampleSummaryNavigatorPlotResponse(SampleSummaryNavigatorPlotResponse value) =>
        new(default, Optional<SampleSummaryNavigatorPlotResponse>.Some(value), default);

    internal static SampleSummaryProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetSampleSummaryDetailResponse([NotNullWhen(true)] out SampleSummaryDetailResponse? value) =>
        _sampleSummaryDetailResponseValue.TryGetValue(out value);

    public bool TryGetSampleSummaryNavigatorPlotResponse([NotNullWhen(true)] out SampleSummaryNavigatorPlotResponse? value) =>
        _sampleSummaryNavigatorPlotResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator SampleSummaryProjectionResponse(SampleSummaryDetailResponse value) =>
        SampleSummaryDetailResponse(value);

    public static implicit operator SampleSummaryProjectionResponse(SampleSummaryNavigatorPlotResponse value) =>
        SampleSummaryNavigatorPlotResponse(value);

    public TResult Match<TResult>(Func<SampleSummaryDetailResponse, TResult> onSampleSummaryDetailResponse,
        Func<SampleSummaryNavigatorPlotResponse, TResult> onSampleSummaryNavigatorPlotResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetSampleSummaryDetailResponse(
                out var sampleSummaryDetailResponseValue) => onSampleSummaryDetailResponse(
                sampleSummaryDetailResponseValue),
            _ when TryGetSampleSummaryNavigatorPlotResponse(
                out var sampleSummaryNavigatorPlotResponseValue) => onSampleSummaryNavigatorPlotResponse(
                sampleSummaryNavigatorPlotResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(SampleSummaryProjectionResponse)} holds no value.")
        };

    public void Match(Action<SampleSummaryDetailResponse> onSampleSummaryDetailResponse,
        Action<SampleSummaryNavigatorPlotResponse> onSampleSummaryNavigatorPlotResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetSampleSummaryDetailResponse(out var sampleSummaryDetailResponseValue)) onSampleSummaryDetailResponse(
            sampleSummaryDetailResponseValue);
        else if (TryGetSampleSummaryNavigatorPlotResponse(
            out var sampleSummaryNavigatorPlotResponseValue)) onSampleSummaryNavigatorPlotResponse(
            sampleSummaryNavigatorPlotResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(SampleSummaryProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(SampleSummaryProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetSampleSummaryDetailResponse(out var value) => other.TryGetSampleSummaryDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetSampleSummaryNavigatorPlotResponse(
                out var value) => other.TryGetSampleSummaryNavigatorPlotResponse(out var otherValue)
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

        if (TryGetSampleSummaryDetailResponse(out var sampleSummaryDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(sampleSummaryDetailResponseValue);
        }
        else if (TryGetSampleSummaryNavigatorPlotResponse(out var sampleSummaryNavigatorPlotResponseValue))
        {
            hash.Add(1);
            hash.AddValue(sampleSummaryNavigatorPlotResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class SampleSummaryProjectionResponseConverter : JsonConverter<SampleSummaryProjectionResponse>
{
    public override SampleSummaryProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => SampleSummaryProjectionResponse.SampleSummaryDetailResponse(
                root.Deserialize<SampleSummaryDetailResponse>(options)!),
            "cipher-smpl-smry-plot" => SampleSummaryProjectionResponse.SampleSummaryNavigatorPlotResponse(
                root.Deserialize<SampleSummaryNavigatorPlotResponse>(options)!),
            _ => SampleSummaryProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        SampleSummaryProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetSampleSummaryDetailResponse(out var sampleSummaryDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, sampleSummaryDetailResponseValue, options);
        }
        else if (value.TryGetSampleSummaryNavigatorPlotResponse(out var sampleSummaryNavigatorPlotResponseValue))
        {
            JsonSerializer.Serialize(writer, sampleSummaryNavigatorPlotResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(SampleSummaryProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
