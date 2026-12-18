using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Assessment search wrapper for GET and POST by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(AssessmentProjectionResponseConverter))]
public record AssessmentProjectionResponse
{
    private readonly Optional<AssessmentDetailSearchResponse> _assessmentDetailSearchResponseValue;

    private readonly Optional<AssessmentNavigatorSearchResponse> _assessmentNavigatorSearchResponseValue;

    private readonly Optional<AssessmentNoncancerSearchResponse> _assessmentNoncancerSearchResponseValue;

    private readonly Optional<AssessmentCancerPotencySearchResponse> _assessmentCancerPotencySearchResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private AssessmentProjectionResponse(Optional<AssessmentDetailSearchResponse> assessmentDetailSearchResponseValue,
        Optional<AssessmentNavigatorSearchResponse> assessmentNavigatorSearchResponseValue,
        Optional<AssessmentNoncancerSearchResponse> assessmentNoncancerSearchResponseValue,
        Optional<AssessmentCancerPotencySearchResponse> assessmentCancerPotencySearchResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _assessmentDetailSearchResponseValue = assessmentDetailSearchResponseValue;
        _assessmentNavigatorSearchResponseValue = assessmentNavigatorSearchResponseValue;
        _assessmentNoncancerSearchResponseValue = assessmentNoncancerSearchResponseValue;
        _assessmentCancerPotencySearchResponseValue = assessmentCancerPotencySearchResponseValue;
        _unknownValue = unknownValue;
    }

    public static AssessmentProjectionResponse AssessmentDetailSearchResponse(AssessmentDetailSearchResponse value) =>
        new(Optional<AssessmentDetailSearchResponse>.Some(value), default, default, default, default);

    public static AssessmentProjectionResponse AssessmentNavigatorSearchResponse(AssessmentNavigatorSearchResponse value) =>
        new(default, Optional<AssessmentNavigatorSearchResponse>.Some(value), default, default, default);

    public static AssessmentProjectionResponse AssessmentNoncancerSearchResponse(AssessmentNoncancerSearchResponse value) =>
        new(default, default, Optional<AssessmentNoncancerSearchResponse>.Some(value), default, default);

    public static AssessmentProjectionResponse AssessmentCancerPotencySearchResponse(AssessmentCancerPotencySearchResponse value) =>
        new(default, default, default, Optional<AssessmentCancerPotencySearchResponse>.Some(value), default);

    internal static AssessmentProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetAssessmentDetailSearchResponse([NotNullWhen(true)] out AssessmentDetailSearchResponse? value) =>
        _assessmentDetailSearchResponseValue.TryGetValue(out value);

    public bool TryGetAssessmentNavigatorSearchResponse([NotNullWhen(true)] out AssessmentNavigatorSearchResponse? value) =>
        _assessmentNavigatorSearchResponseValue.TryGetValue(out value);

    public bool TryGetAssessmentNoncancerSearchResponse([NotNullWhen(true)] out AssessmentNoncancerSearchResponse? value) =>
        _assessmentNoncancerSearchResponseValue.TryGetValue(out value);

    public bool TryGetAssessmentCancerPotencySearchResponse([NotNullWhen(true)] out AssessmentCancerPotencySearchResponse? value) =>
        _assessmentCancerPotencySearchResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator AssessmentProjectionResponse(AssessmentDetailSearchResponse value) =>
        AssessmentDetailSearchResponse(value);

    public static implicit operator AssessmentProjectionResponse(AssessmentNavigatorSearchResponse value) =>
        AssessmentNavigatorSearchResponse(value);

    public static implicit operator AssessmentProjectionResponse(AssessmentNoncancerSearchResponse value) =>
        AssessmentNoncancerSearchResponse(value);

    public static implicit operator AssessmentProjectionResponse(AssessmentCancerPotencySearchResponse value) =>
        AssessmentCancerPotencySearchResponse(value);

    public TResult Match<TResult>(Func<AssessmentDetailSearchResponse, TResult> onAssessmentDetailSearchResponse,
        Func<AssessmentNavigatorSearchResponse, TResult> onAssessmentNavigatorSearchResponse,
        Func<AssessmentNoncancerSearchResponse, TResult> onAssessmentNoncancerSearchResponse,
        Func<AssessmentCancerPotencySearchResponse, TResult> onAssessmentCancerPotencySearchResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetAssessmentDetailSearchResponse(
                out var assessmentDetailSearchResponseValue) => onAssessmentDetailSearchResponse(
                assessmentDetailSearchResponseValue),
            _ when TryGetAssessmentNavigatorSearchResponse(
                out var assessmentNavigatorSearchResponseValue) => onAssessmentNavigatorSearchResponse(
                assessmentNavigatorSearchResponseValue),
            _ when TryGetAssessmentNoncancerSearchResponse(
                out var assessmentNoncancerSearchResponseValue) => onAssessmentNoncancerSearchResponse(
                assessmentNoncancerSearchResponseValue),
            _ when TryGetAssessmentCancerPotencySearchResponse(
                out var assessmentCancerPotencySearchResponseValue) => onAssessmentCancerPotencySearchResponse(
                assessmentCancerPotencySearchResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(AssessmentProjectionResponse)} holds no value.")
        };

    public void Match(Action<AssessmentDetailSearchResponse> onAssessmentDetailSearchResponse,
        Action<AssessmentNavigatorSearchResponse> onAssessmentNavigatorSearchResponse,
        Action<AssessmentNoncancerSearchResponse> onAssessmentNoncancerSearchResponse,
        Action<AssessmentCancerPotencySearchResponse> onAssessmentCancerPotencySearchResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetAssessmentDetailSearchResponse(
            out var assessmentDetailSearchResponseValue)) onAssessmentDetailSearchResponse(
            assessmentDetailSearchResponseValue);
        else if (TryGetAssessmentNavigatorSearchResponse(
            out var assessmentNavigatorSearchResponseValue)) onAssessmentNavigatorSearchResponse(
            assessmentNavigatorSearchResponseValue);
        else if (TryGetAssessmentNoncancerSearchResponse(
            out var assessmentNoncancerSearchResponseValue)) onAssessmentNoncancerSearchResponse(
            assessmentNoncancerSearchResponseValue);
        else if (TryGetAssessmentCancerPotencySearchResponse(
            out var assessmentCancerPotencySearchResponseValue)) onAssessmentCancerPotencySearchResponse(
            assessmentCancerPotencySearchResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(AssessmentProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(AssessmentProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetAssessmentDetailSearchResponse(out var value) => other.TryGetAssessmentDetailSearchResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetAssessmentNavigatorSearchResponse(
                out var value) => other.TryGetAssessmentNavigatorSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetAssessmentNoncancerSearchResponse(
                out var value) => other.TryGetAssessmentNoncancerSearchResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetAssessmentCancerPotencySearchResponse(
                out var value) => other.TryGetAssessmentCancerPotencySearchResponse(out var otherValue)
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

        if (TryGetAssessmentDetailSearchResponse(out var assessmentDetailSearchResponseValue))
        {
            hash.Add(0);
            hash.AddValue(assessmentDetailSearchResponseValue);
        }
        else if (TryGetAssessmentNavigatorSearchResponse(out var assessmentNavigatorSearchResponseValue))
        {
            hash.Add(1);
            hash.AddValue(assessmentNavigatorSearchResponseValue);
        }
        else if (TryGetAssessmentNoncancerSearchResponse(out var assessmentNoncancerSearchResponseValue))
        {
            hash.Add(2);
            hash.AddValue(assessmentNoncancerSearchResponseValue);
        }
        else if (TryGetAssessmentCancerPotencySearchResponse(out var assessmentCancerPotencySearchResponseValue))
        {
            hash.Add(3);
            hash.AddValue(assessmentCancerPotencySearchResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(4);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class AssessmentProjectionResponseConverter : JsonConverter<AssessmentProjectionResponse>
{
    public override AssessmentProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => AssessmentProjectionResponse.AssessmentDetailSearchResponse(
                root.Deserialize<AssessmentDetailSearchResponse>(options)!),
            "cipher-exec-summary" => AssessmentProjectionResponse.AssessmentNavigatorSearchResponse(
                root.Deserialize<AssessmentNavigatorSearchResponse>(options)!),
            "noncancer-assessments" => AssessmentProjectionResponse.AssessmentNoncancerSearchResponse(
                root.Deserialize<AssessmentNoncancerSearchResponse>(options)!),
            "assessments-cancer-potency" => AssessmentProjectionResponse.AssessmentCancerPotencySearchResponse(
                root.Deserialize<AssessmentCancerPotencySearchResponse>(options)!),
            _ => AssessmentProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer, AssessmentProjectionResponse value, JsonSerializerOptions options)
    {
        if (value.TryGetAssessmentDetailSearchResponse(out var assessmentDetailSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, assessmentDetailSearchResponseValue, options);
        }
        else if (value.TryGetAssessmentNavigatorSearchResponse(out var assessmentNavigatorSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, assessmentNavigatorSearchResponseValue, options);
        }
        else if (value.TryGetAssessmentNoncancerSearchResponse(out var assessmentNoncancerSearchResponseValue))
        {
            JsonSerializer.Serialize(writer, assessmentNoncancerSearchResponseValue, options);
        }
        else if (value.TryGetAssessmentCancerPotencySearchResponse(out var assessmentCancerPotencySearchResponseValue))
        {
            JsonSerializer.Serialize(writer, assessmentCancerPotencySearchResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(AssessmentProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
