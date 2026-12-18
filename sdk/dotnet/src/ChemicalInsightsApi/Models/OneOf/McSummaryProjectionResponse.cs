using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Response for the mc bioactivity summary endpoint; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(McSummaryProjectionResponseConverter))]
public record McSummaryProjectionResponse
{
    private readonly Optional<McSummaryListResponse> _mcSummaryListResponseValue;

    private readonly Optional<McSummaryNavigatorMcSumMedAc50SearchResponse> _mcSummaryNavigatorMcSumMedAc50SearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private McSummaryProjectionResponse(Optional<McSummaryListResponse> mcSummaryListResponseValue,
        Optional<McSummaryNavigatorMcSumMedAc50SearchResponse> mcSummaryNavigatorMcSumMedAc50SearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _mcSummaryListResponseValue = mcSummaryListResponseValue;
        _mcSummaryNavigatorMcSumMedAc50SearchResponseValue = mcSummaryNavigatorMcSumMedAc50SearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static McSummaryProjectionResponse McSummaryListResponse(McSummaryListResponse value) =>
        new(Optional<McSummaryListResponse>.Some(value), default, default);

    public static McSummaryProjectionResponse McSummaryNavigatorMcSumMedAc50SearchResponse(McSummaryNavigatorMcSumMedAc50SearchResponse value) =>
        new(default, Optional<McSummaryNavigatorMcSumMedAc50SearchResponse>.Some(value), default);

    internal static McSummaryProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetMcSummaryListResponse([NotNullWhen(true)] out McSummaryListResponse? value) =>
        _mcSummaryListResponseValue.TryGetValue(out value);

    public bool TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse([NotNullWhen(true)] out McSummaryNavigatorMcSumMedAc50SearchResponse? value) =>
        _mcSummaryNavigatorMcSumMedAc50SearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator McSummaryProjectionResponse(McSummaryListResponse value) =>
        McSummaryListResponse(value);

    public static implicit operator McSummaryProjectionResponse(McSummaryNavigatorMcSumMedAc50SearchResponse value) =>
        McSummaryNavigatorMcSumMedAc50SearchResponse(value);

    public TResult Match<TResult>(Func<McSummaryListResponse, TResult> onMcSummaryListResponse,
        Func<McSummaryNavigatorMcSumMedAc50SearchResponse, TResult> onMcSummaryNavigatorMcSumMedAc50SearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetMcSummaryListResponse(out var mcSummaryListResponseValue) => onMcSummaryListResponse(
                mcSummaryListResponseValue),
            _ when TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(
                out var mcSummaryNavigatorMcSumMedAc50SearchResponseValue) => onMcSummaryNavigatorMcSumMedAc50SearchResponse(
                mcSummaryNavigatorMcSumMedAc50SearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(McSummaryProjectionResponse)} holds no value.")
        };

    public void Match(Action<McSummaryListResponse> onMcSummaryListResponse,
        Action<McSummaryNavigatorMcSumMedAc50SearchResponse> onMcSummaryNavigatorMcSumMedAc50SearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetMcSummaryListResponse(out var mcSummaryListResponseValue)) onMcSummaryListResponse(
            mcSummaryListResponseValue);
        else if (TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(
            out var mcSummaryNavigatorMcSumMedAc50SearchResponseValue)) onMcSummaryNavigatorMcSumMedAc50SearchResponse(
            mcSummaryNavigatorMcSumMedAc50SearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(McSummaryProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(McSummaryProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetMcSummaryListResponse(out var value) => other.TryGetMcSummaryListResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(
                out var value) => other.TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(out var otherValue)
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

        if (TryGetMcSummaryListResponse(out var mcSummaryListResponseValue))
        {
            hash.Add(0);
            hash.AddValue(mcSummaryListResponseValue);
        }
        else if (TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(
            out var mcSummaryNavigatorMcSumMedAc50SearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(mcSummaryNavigatorMcSumMedAc50SearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class McSummaryProjectionResponseConverter : JsonConverter<McSummaryProjectionResponse>
{
    public override McSummaryProjectionResponse Read(ref Utf8JsonReader reader,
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
            "list" => McSummaryProjectionResponse.McSummaryListResponse(root.Deserialize<McSummaryListResponse>(
                options)!),
            "cipher-mc-sum-med-ac50" => McSummaryProjectionResponse.McSummaryNavigatorMcSumMedAc50SearchResponse(
                root.Deserialize<McSummaryNavigatorMcSumMedAc50SearchResponse>(options)!),
            _ => McSummaryProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, McSummaryProjectionResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetMcSummaryListResponse(out var mcSummaryListResponseValue))
        {
            JsonSerializer.Serialize(writer, mcSummaryListResponseValue, options);
        }
        else if (value.TryGetMcSummaryNavigatorMcSumMedAc50SearchResponse(
            out var mcSummaryNavigatorMcSumMedAc50SearchResponseValue))
        {
            JsonSerializer.Serialize(writer, mcSummaryNavigatorMcSumMedAc50SearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(McSummaryProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
