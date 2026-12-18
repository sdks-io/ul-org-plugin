using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// In vivo summary search wrapper for GET and POST by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(InVivoSummaryLookupProjectionResponseConverter))]
public record InVivoSummaryLookupProjectionResponse
{
    private readonly Optional<InVivoSummaryDetailSearchResponse> _inVivoSummaryDetailSearchResponseValue;

    private readonly Optional<InVivoNavigatorSearchResponse> _inVivoNavigatorSearchResponseValue;

    private readonly Optional<InVivoHumanSearchResponse> _inVivoHumanSearchResponseValue;

    private readonly Optional<InVivoDoseResponseSearchResponse> _inVivoDoseResponseSearchResponseValue;

    private readonly Optional<InVivoEndocrineScreeningSearchResponse> _inVivoEndocrineScreeningSearchResponseValue;

    private readonly Optional<InVivoMortalityResponseSearchResponse> _inVivoMortalityResponseSearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private InVivoSummaryLookupProjectionResponse(Optional<InVivoSummaryDetailSearchResponse> inVivoSummaryDetailSearchResponseValue,
        Optional<InVivoNavigatorSearchResponse> inVivoNavigatorSearchResponseValue,
        Optional<InVivoHumanSearchResponse> inVivoHumanSearchResponseValue,
        Optional<InVivoDoseResponseSearchResponse> inVivoDoseResponseSearchResponseValue,
        Optional<InVivoEndocrineScreeningSearchResponse> inVivoEndocrineScreeningSearchResponseValue,
        Optional<InVivoMortalityResponseSearchResponse> inVivoMortalityResponseSearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _inVivoSummaryDetailSearchResponseValue = inVivoSummaryDetailSearchResponseValue;
        _inVivoNavigatorSearchResponseValue = inVivoNavigatorSearchResponseValue;
        _inVivoHumanSearchResponseValue = inVivoHumanSearchResponseValue;
        _inVivoDoseResponseSearchResponseValue = inVivoDoseResponseSearchResponseValue;
        _inVivoEndocrineScreeningSearchResponseValue = inVivoEndocrineScreeningSearchResponseValue;
        _inVivoMortalityResponseSearchResponseValue = inVivoMortalityResponseSearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static InVivoSummaryLookupProjectionResponse InVivoSummaryDetailSearchResponse(InVivoSummaryDetailSearchResponse value) =>
        new(
            Optional<InVivoSummaryDetailSearchResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default);

    public static InVivoSummaryLookupProjectionResponse InVivoNavigatorSearchResponse(InVivoNavigatorSearchResponse value) =>
        new(default, Optional<InVivoNavigatorSearchResponse>.Some(value), default, default, default, default, default);

    public static InVivoSummaryLookupProjectionResponse InVivoHumanSearchResponse(InVivoHumanSearchResponse value) =>
        new(default, default, Optional<InVivoHumanSearchResponse>.Some(value), default, default, default, default);

    public static InVivoSummaryLookupProjectionResponse InVivoDoseResponseSearchResponse(InVivoDoseResponseSearchResponse value) =>
        new(
            default,
            default,
            default,
            Optional<InVivoDoseResponseSearchResponse>.Some(value),
            default,
            default,
            default);

    public static InVivoSummaryLookupProjectionResponse InVivoEndocrineScreeningSearchResponse(InVivoEndocrineScreeningSearchResponse value) =>
        new(
            default,
            default,
            default,
            default,
            Optional<InVivoEndocrineScreeningSearchResponse>.Some(value),
            default,
            default);

    public static InVivoSummaryLookupProjectionResponse InVivoMortalityResponseSearchResponse(InVivoMortalityResponseSearchResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            Optional<InVivoMortalityResponseSearchResponse>.Some(value),
            default);

    internal static InVivoSummaryLookupProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetInVivoSummaryDetailSearchResponse([NotNullWhen(true)] out InVivoSummaryDetailSearchResponse? value) =>
        _inVivoSummaryDetailSearchResponseValue.TryGetValue(out value);

    public bool TryGetInVivoNavigatorSearchResponse([NotNullWhen(true)] out InVivoNavigatorSearchResponse? value) =>
        _inVivoNavigatorSearchResponseValue.TryGetValue(out value);

    public bool TryGetInVivoHumanSearchResponse([NotNullWhen(true)] out InVivoHumanSearchResponse? value) =>
        _inVivoHumanSearchResponseValue.TryGetValue(out value);

    public bool TryGetInVivoDoseResponseSearchResponse([NotNullWhen(true)] out InVivoDoseResponseSearchResponse? value) =>
        _inVivoDoseResponseSearchResponseValue.TryGetValue(out value);

    public bool TryGetInVivoEndocrineScreeningSearchResponse([NotNullWhen(true)] out InVivoEndocrineScreeningSearchResponse? value) =>
        _inVivoEndocrineScreeningSearchResponseValue.TryGetValue(out value);

    public bool TryGetInVivoMortalityResponseSearchResponse([NotNullWhen(true)] out InVivoMortalityResponseSearchResponse? value) =>
        _inVivoMortalityResponseSearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoSummaryDetailSearchResponse value) =>
        InVivoSummaryDetailSearchResponse(value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoNavigatorSearchResponse value) =>
        InVivoNavigatorSearchResponse(value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoHumanSearchResponse value) =>
        InVivoHumanSearchResponse(value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoDoseResponseSearchResponse value) =>
        InVivoDoseResponseSearchResponse(value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoEndocrineScreeningSearchResponse value) =>
        InVivoEndocrineScreeningSearchResponse(value);

    public static implicit operator InVivoSummaryLookupProjectionResponse(InVivoMortalityResponseSearchResponse value) =>
        InVivoMortalityResponseSearchResponse(value);

    public TResult Match<TResult>(Func<InVivoSummaryDetailSearchResponse, TResult> onInVivoSummaryDetailSearchResponse,
        Func<InVivoNavigatorSearchResponse, TResult> onInVivoNavigatorSearchResponse,
        Func<InVivoHumanSearchResponse, TResult> onInVivoHumanSearchResponse,
        Func<InVivoDoseResponseSearchResponse, TResult> onInVivoDoseResponseSearchResponse,
        Func<InVivoEndocrineScreeningSearchResponse, TResult> onInVivoEndocrineScreeningSearchResponse,
        Func<InVivoMortalityResponseSearchResponse, TResult> onInVivoMortalityResponseSearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetInVivoSummaryDetailSearchResponse(
                out var inVivoSummaryDetailSearchResponseValue) => onInVivoSummaryDetailSearchResponse(
                inVivoSummaryDetailSearchResponseValue),
            _ when TryGetInVivoNavigatorSearchResponse(
                out var inVivoNavigatorSearchResponseValue) => onInVivoNavigatorSearchResponse(
                inVivoNavigatorSearchResponseValue),
            _ when TryGetInVivoHumanSearchResponse(
                out var inVivoHumanSearchResponseValue) => onInVivoHumanSearchResponse(inVivoHumanSearchResponseValue),
            _ when TryGetInVivoDoseResponseSearchResponse(
                out var inVivoDoseResponseSearchResponseValue) => onInVivoDoseResponseSearchResponse(
                inVivoDoseResponseSearchResponseValue),
            _ when TryGetInVivoEndocrineScreeningSearchResponse(
                out var inVivoEndocrineScreeningSearchResponseValue) => onInVivoEndocrineScreeningSearchResponse(
                inVivoEndocrineScreeningSearchResponseValue),
            _ when TryGetInVivoMortalityResponseSearchResponse(
                out var inVivoMortalityResponseSearchResponseValue) => onInVivoMortalityResponseSearchResponse(
                inVivoMortalityResponseSearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(InVivoSummaryLookupProjectionResponse)} holds no value.")
        };

    public void Match(Action<InVivoSummaryDetailSearchResponse> onInVivoSummaryDetailSearchResponse,
        Action<InVivoNavigatorSearchResponse> onInVivoNavigatorSearchResponse,
        Action<InVivoHumanSearchResponse> onInVivoHumanSearchResponse,
        Action<InVivoDoseResponseSearchResponse> onInVivoDoseResponseSearchResponse,
        Action<InVivoEndocrineScreeningSearchResponse> onInVivoEndocrineScreeningSearchResponse,
        Action<InVivoMortalityResponseSearchResponse> onInVivoMortalityResponseSearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetInVivoSummaryDetailSearchResponse(
            out var inVivoSummaryDetailSearchResponseValue)) onInVivoSummaryDetailSearchResponse(
            inVivoSummaryDetailSearchResponseValue);
        else if (TryGetInVivoNavigatorSearchResponse(
            out var inVivoNavigatorSearchResponseValue)) onInVivoNavigatorSearchResponse(
            inVivoNavigatorSearchResponseValue);
        else if (TryGetInVivoHumanSearchResponse(out var inVivoHumanSearchResponseValue)) onInVivoHumanSearchResponse(
            inVivoHumanSearchResponseValue);
        else if (TryGetInVivoDoseResponseSearchResponse(
            out var inVivoDoseResponseSearchResponseValue)) onInVivoDoseResponseSearchResponse(
            inVivoDoseResponseSearchResponseValue);
        else if (TryGetInVivoEndocrineScreeningSearchResponse(
            out var inVivoEndocrineScreeningSearchResponseValue)) onInVivoEndocrineScreeningSearchResponse(
            inVivoEndocrineScreeningSearchResponseValue);
        else if (TryGetInVivoMortalityResponseSearchResponse(
            out var inVivoMortalityResponseSearchResponseValue)) onInVivoMortalityResponseSearchResponse(
            inVivoMortalityResponseSearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(InVivoSummaryLookupProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(InVivoSummaryLookupProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetInVivoSummaryDetailSearchResponse(
                out var value) => other.TryGetInVivoSummaryDetailSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetInVivoNavigatorSearchResponse(out var value) => other.TryGetInVivoNavigatorSearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetInVivoHumanSearchResponse(out var value) => other.TryGetInVivoHumanSearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetInVivoDoseResponseSearchResponse(
                out var value) => other.TryGetInVivoDoseResponseSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetInVivoEndocrineScreeningSearchResponse(
                out var value) => other.TryGetInVivoEndocrineScreeningSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetInVivoMortalityResponseSearchResponse(
                out var value) => other.TryGetInVivoMortalityResponseSearchResponse(out var otherValue)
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

        if (TryGetInVivoSummaryDetailSearchResponse(out var inVivoSummaryDetailSearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(inVivoSummaryDetailSearchResponseValue);
        }
        else if (TryGetInVivoNavigatorSearchResponse(out var inVivoNavigatorSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(inVivoNavigatorSearchResponseValue);
        }
        else if (TryGetInVivoHumanSearchResponse(out var inVivoHumanSearchResponseValue))
        {
            hash.Add(2);
            hash.AddValue(inVivoHumanSearchResponseValue);
        }
        else if (TryGetInVivoDoseResponseSearchResponse(out var inVivoDoseResponseSearchResponseValue))
        {
            hash.Add(3);
            hash.AddValue(inVivoDoseResponseSearchResponseValue);
        }
        else if (TryGetInVivoEndocrineScreeningSearchResponse(out var inVivoEndocrineScreeningSearchResponseValue))
        {
            hash.Add(4);
            hash.AddValue(inVivoEndocrineScreeningSearchResponseValue);
        }
        else if (TryGetInVivoMortalityResponseSearchResponse(out var inVivoMortalityResponseSearchResponseValue))
        {
            hash.Add(5);
            hash.AddValue(inVivoMortalityResponseSearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(6);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class InVivoSummaryLookupProjectionResponseConverter : JsonConverter<InVivoSummaryLookupProjectionResponse>
{
    public override InVivoSummaryLookupProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => InVivoSummaryLookupProjectionResponse.InVivoSummaryDetailSearchResponse(
                root.Deserialize<InVivoSummaryDetailSearchResponse>(options)!),
            "cipher-exec-summary" => InVivoSummaryLookupProjectionResponse.InVivoNavigatorSearchResponse(
                root.Deserialize<InVivoNavigatorSearchResponse>(options)!),
            "in-vivo-human" => InVivoSummaryLookupProjectionResponse.InVivoHumanSearchResponse(
                root.Deserialize<InVivoHumanSearchResponse>(options)!),
            "in-vivo-dose-response" => InVivoSummaryLookupProjectionResponse.InVivoDoseResponseSearchResponse(
                root.Deserialize<InVivoDoseResponseSearchResponse>(options)!),
            "in-vivo-endocrine-screening" => InVivoSummaryLookupProjectionResponse.InVivoEndocrineScreeningSearchResponse(
                root.Deserialize<InVivoEndocrineScreeningSearchResponse>(options)!),
            "in-vivo-mortality-response" => InVivoSummaryLookupProjectionResponse.InVivoMortalityResponseSearchResponse(
                root.Deserialize<InVivoMortalityResponseSearchResponse>(options)!),
            _ => InVivoSummaryLookupProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        InVivoSummaryLookupProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetInVivoSummaryDetailSearchResponse(out var inVivoSummaryDetailSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoSummaryDetailSearchResponseValue, options);
        }
        else if (value.TryGetInVivoNavigatorSearchResponse(out var inVivoNavigatorSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoNavigatorSearchResponseValue, options);
        }
        else if (value.TryGetInVivoHumanSearchResponse(out var inVivoHumanSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoHumanSearchResponseValue, options);
        }
        else if (value.TryGetInVivoDoseResponseSearchResponse(out var inVivoDoseResponseSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoDoseResponseSearchResponseValue, options);
        }
        else if (value.TryGetInVivoEndocrineScreeningSearchResponse(
            out var inVivoEndocrineScreeningSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoEndocrineScreeningSearchResponseValue, options);
        }
        else if (value.TryGetInVivoMortalityResponseSearchResponse(out var inVivoMortalityResponseSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, inVivoMortalityResponseSearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(InVivoSummaryLookupProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
