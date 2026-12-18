using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// HtppPod item returned by the by-cichem-id endpoints; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(HtppPodProjectionResponseConverter))]
public record HtppPodProjectionResponse
{
    private readonly Optional<HtppPodDetailResponse> _htppPodDetailResponseValue;

    private readonly Optional<ProfilingPodNavigatorWrapperResponse> _profilingPodNavigatorWrapperResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private HtppPodProjectionResponse(Optional<HtppPodDetailResponse> htppPodDetailResponseValue,
        Optional<ProfilingPodNavigatorWrapperResponse> profilingPodNavigatorWrapperResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _htppPodDetailResponseValue = htppPodDetailResponseValue;
        _profilingPodNavigatorWrapperResponseValue = profilingPodNavigatorWrapperResponseValue;
        _unknownValue = unknownValue;
    }

    public static HtppPodProjectionResponse HtppPodDetailResponse(HtppPodDetailResponse value) =>
        new(Optional<HtppPodDetailResponse>.Some(value), default, default);

    public static HtppPodProjectionResponse ProfilingPodNavigatorWrapperResponse(ProfilingPodNavigatorWrapperResponse value) =>
        new(default, Optional<ProfilingPodNavigatorWrapperResponse>.Some(value), default);

    internal static HtppPodProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetHtppPodDetailResponse([NotNullWhen(true)] out HtppPodDetailResponse? value) =>
        _htppPodDetailResponseValue.TryGetValue(out value);

    public bool TryGetProfilingPodNavigatorWrapperResponse([NotNullWhen(true)] out ProfilingPodNavigatorWrapperResponse? value) =>
        _profilingPodNavigatorWrapperResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator HtppPodProjectionResponse(HtppPodDetailResponse value) =>
        HtppPodDetailResponse(value);

    public static implicit operator HtppPodProjectionResponse(ProfilingPodNavigatorWrapperResponse value) =>
        ProfilingPodNavigatorWrapperResponse(value);

    public TResult Match<TResult>(Func<HtppPodDetailResponse, TResult> onHtppPodDetailResponse,
        Func<ProfilingPodNavigatorWrapperResponse, TResult> onProfilingPodNavigatorWrapperResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetHtppPodDetailResponse(out var htppPodDetailResponseValue) => onHtppPodDetailResponse(
                htppPodDetailResponseValue),
            _ when TryGetProfilingPodNavigatorWrapperResponse(
                out var profilingPodNavigatorWrapperResponseValue) => onProfilingPodNavigatorWrapperResponse(
                profilingPodNavigatorWrapperResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(HtppPodProjectionResponse)} holds no value.")
        };

    public void Match(Action<HtppPodDetailResponse> onHtppPodDetailResponse,
        Action<ProfilingPodNavigatorWrapperResponse> onProfilingPodNavigatorWrapperResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetHtppPodDetailResponse(out var htppPodDetailResponseValue)) onHtppPodDetailResponse(
            htppPodDetailResponseValue);
        else if (TryGetProfilingPodNavigatorWrapperResponse(
            out var profilingPodNavigatorWrapperResponseValue)) onProfilingPodNavigatorWrapperResponse(
            profilingPodNavigatorWrapperResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(HtppPodProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(HtppPodProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetHtppPodDetailResponse(out var value) => other.TryGetHtppPodDetailResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetProfilingPodNavigatorWrapperResponse(
                out var value) => other.TryGetProfilingPodNavigatorWrapperResponse(out var otherValue)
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

        if (TryGetHtppPodDetailResponse(out var htppPodDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(htppPodDetailResponseValue);
        }
        else if (TryGetProfilingPodNavigatorWrapperResponse(out var profilingPodNavigatorWrapperResponseValue))
        {
            hash.Add(1);
            hash.AddValue(profilingPodNavigatorWrapperResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class HtppPodProjectionResponseConverter : JsonConverter<HtppPodProjectionResponse>
{
    public override HtppPodProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => HtppPodProjectionResponse.HtppPodDetailResponse(root.Deserialize<HtppPodDetailResponse>(
                options)!),
            "cipher-pod" => HtppPodProjectionResponse.ProfilingPodNavigatorWrapperResponse(
                root.Deserialize<ProfilingPodNavigatorWrapperResponse>(options)!),
            _ => HtppPodProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, HtppPodProjectionResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetHtppPodDetailResponse(out var htppPodDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, htppPodDetailResponseValue, options);
        }
        else if (value.TryGetProfilingPodNavigatorWrapperResponse(out var profilingPodNavigatorWrapperResponseValue))
        {
            JsonSerializer.Serialize(writer, profilingPodNavigatorWrapperResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(HtppPodProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
