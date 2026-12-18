using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Study detections row search by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(StudyDetectionProjectionResponseConverter))]
public record StudyDetectionProjectionResponse
{
    private readonly Optional<StudyDetectionDetailResponse> _studyDetectionDetailResponseValue;

    private readonly Optional<StudyDetectionNavigatorBySourceResponse> _studyDetectionNavigatorBySourceResponseValue;

    private readonly Optional<StudyDetectionNavigatorByCountryResponse> _studyDetectionNavigatorByCountryResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private StudyDetectionProjectionResponse(Optional<StudyDetectionDetailResponse> studyDetectionDetailResponseValue,
        Optional<StudyDetectionNavigatorBySourceResponse> studyDetectionNavigatorBySourceResponseValue,
        Optional<StudyDetectionNavigatorByCountryResponse> studyDetectionNavigatorByCountryResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _studyDetectionDetailResponseValue = studyDetectionDetailResponseValue;
        _studyDetectionNavigatorBySourceResponseValue = studyDetectionNavigatorBySourceResponseValue;
        _studyDetectionNavigatorByCountryResponseValue = studyDetectionNavigatorByCountryResponseValue;
        _unknownValue = unknownValue;
    }

    public static StudyDetectionProjectionResponse StudyDetectionDetailResponse(StudyDetectionDetailResponse value) =>
        new(Optional<StudyDetectionDetailResponse>.Some(value), default, default, default);

    public static StudyDetectionProjectionResponse StudyDetectionNavigatorBySourceResponse(StudyDetectionNavigatorBySourceResponse value) =>
        new(default, Optional<StudyDetectionNavigatorBySourceResponse>.Some(value), default, default);

    public static StudyDetectionProjectionResponse StudyDetectionNavigatorByCountryResponse(StudyDetectionNavigatorByCountryResponse value) =>
        new(default, default, Optional<StudyDetectionNavigatorByCountryResponse>.Some(value), default);

    internal static StudyDetectionProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetStudyDetectionDetailResponse([NotNullWhen(true)] out StudyDetectionDetailResponse? value) =>
        _studyDetectionDetailResponseValue.TryGetValue(out value);

    public bool TryGetStudyDetectionNavigatorBySourceResponse([NotNullWhen(true)] out StudyDetectionNavigatorBySourceResponse? value) =>
        _studyDetectionNavigatorBySourceResponseValue.TryGetValue(out value);

    public bool TryGetStudyDetectionNavigatorByCountryResponse([NotNullWhen(true)] out StudyDetectionNavigatorByCountryResponse? value) =>
        _studyDetectionNavigatorByCountryResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator StudyDetectionProjectionResponse(StudyDetectionDetailResponse value) =>
        StudyDetectionDetailResponse(value);

    public static implicit operator StudyDetectionProjectionResponse(StudyDetectionNavigatorBySourceResponse value) =>
        StudyDetectionNavigatorBySourceResponse(value);

    public static implicit operator StudyDetectionProjectionResponse(StudyDetectionNavigatorByCountryResponse value) =>
        StudyDetectionNavigatorByCountryResponse(value);

    public TResult Match<TResult>(Func<StudyDetectionDetailResponse, TResult> onStudyDetectionDetailResponse,
        Func<StudyDetectionNavigatorBySourceResponse, TResult> onStudyDetectionNavigatorBySourceResponse,
        Func<StudyDetectionNavigatorByCountryResponse, TResult> onStudyDetectionNavigatorByCountryResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetStudyDetectionDetailResponse(
                out var studyDetectionDetailResponseValue) => onStudyDetectionDetailResponse(
                studyDetectionDetailResponseValue),
            _ when TryGetStudyDetectionNavigatorBySourceResponse(
                out var studyDetectionNavigatorBySourceResponseValue) => onStudyDetectionNavigatorBySourceResponse(
                studyDetectionNavigatorBySourceResponseValue),
            _ when TryGetStudyDetectionNavigatorByCountryResponse(
                out var studyDetectionNavigatorByCountryResponseValue) => onStudyDetectionNavigatorByCountryResponse(
                studyDetectionNavigatorByCountryResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(StudyDetectionProjectionResponse)} holds no value.")
        };

    public void Match(Action<StudyDetectionDetailResponse> onStudyDetectionDetailResponse,
        Action<StudyDetectionNavigatorBySourceResponse> onStudyDetectionNavigatorBySourceResponse,
        Action<StudyDetectionNavigatorByCountryResponse> onStudyDetectionNavigatorByCountryResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetStudyDetectionDetailResponse(
            out var studyDetectionDetailResponseValue)) onStudyDetectionDetailResponse(
            studyDetectionDetailResponseValue);
        else if (TryGetStudyDetectionNavigatorBySourceResponse(
            out var studyDetectionNavigatorBySourceResponseValue)) onStudyDetectionNavigatorBySourceResponse(
            studyDetectionNavigatorBySourceResponseValue);
        else if (TryGetStudyDetectionNavigatorByCountryResponse(
            out var studyDetectionNavigatorByCountryResponseValue)) onStudyDetectionNavigatorByCountryResponse(
            studyDetectionNavigatorByCountryResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(StudyDetectionProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(StudyDetectionProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetStudyDetectionDetailResponse(out var value) => other.TryGetStudyDetectionDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetStudyDetectionNavigatorBySourceResponse(
                out var value) => other.TryGetStudyDetectionNavigatorBySourceResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetStudyDetectionNavigatorByCountryResponse(
                out var value) => other.TryGetStudyDetectionNavigatorByCountryResponse(out var otherValue)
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

        if (TryGetStudyDetectionDetailResponse(out var studyDetectionDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(studyDetectionDetailResponseValue);
        }
        else if (TryGetStudyDetectionNavigatorBySourceResponse(out var studyDetectionNavigatorBySourceResponseValue))
        {
            hash.Add(1);
            hash.AddValue(studyDetectionNavigatorBySourceResponseValue);
        }
        else if (TryGetStudyDetectionNavigatorByCountryResponse(out var studyDetectionNavigatorByCountryResponseValue))
        {
            hash.Add(2);
            hash.AddValue(studyDetectionNavigatorByCountryResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class StudyDetectionProjectionResponseConverter : JsonConverter<StudyDetectionProjectionResponse>
{
    public override StudyDetectionProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => StudyDetectionProjectionResponse.StudyDetectionDetailResponse(
                root.Deserialize<StudyDetectionDetailResponse>(options)!),
            "cipher-grp-pop-by-source" => StudyDetectionProjectionResponse.StudyDetectionNavigatorBySourceResponse(
                root.Deserialize<StudyDetectionNavigatorBySourceResponse>(options)!),
            "cipher-grp-pop-by-country" => StudyDetectionProjectionResponse.StudyDetectionNavigatorByCountryResponse(
                root.Deserialize<StudyDetectionNavigatorByCountryResponse>(options)!),
            _ => StudyDetectionProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        StudyDetectionProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetStudyDetectionDetailResponse(out var studyDetectionDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, studyDetectionDetailResponseValue, options);
        }
        else if (value.TryGetStudyDetectionNavigatorBySourceResponse(
            out var studyDetectionNavigatorBySourceResponseValue))
        {
            JsonSerializer.Serialize(writer, studyDetectionNavigatorBySourceResponseValue, options);
        }
        else if (value.TryGetStudyDetectionNavigatorByCountryResponse(
            out var studyDetectionNavigatorByCountryResponseValue))
        {
            JsonSerializer.Serialize(writer, studyDetectionNavigatorByCountryResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(StudyDetectionProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
