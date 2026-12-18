using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// IVIVE chemicals row for search by CiChem ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(IviveChemicalProjectionResponseConverter))]
public record IviveChemicalProjectionResponse
{
    private readonly Optional<IviveChemicalDetailResponse> _iviveChemicalDetailResponseValue;

    private readonly Optional<IviveChemicalNavigatorResponse> _iviveChemicalNavigatorResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private IviveChemicalProjectionResponse(Optional<IviveChemicalDetailResponse> iviveChemicalDetailResponseValue,
        Optional<IviveChemicalNavigatorResponse> iviveChemicalNavigatorResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _iviveChemicalDetailResponseValue = iviveChemicalDetailResponseValue;
        _iviveChemicalNavigatorResponseValue = iviveChemicalNavigatorResponseValue;
        _unknownValue = unknownValue;
    }

    public static IviveChemicalProjectionResponse IviveChemicalDetailResponse(IviveChemicalDetailResponse value) =>
        new(Optional<IviveChemicalDetailResponse>.Some(value), default, default);

    public static IviveChemicalProjectionResponse IviveChemicalNavigatorResponse(IviveChemicalNavigatorResponse value) =>
        new(default, Optional<IviveChemicalNavigatorResponse>.Some(value), default);

    internal static IviveChemicalProjectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetIviveChemicalDetailResponse([NotNullWhen(true)] out IviveChemicalDetailResponse? value) =>
        _iviveChemicalDetailResponseValue.TryGetValue(out value);

    public bool TryGetIviveChemicalNavigatorResponse([NotNullWhen(true)] out IviveChemicalNavigatorResponse? value) =>
        _iviveChemicalNavigatorResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator IviveChemicalProjectionResponse(IviveChemicalDetailResponse value) =>
        IviveChemicalDetailResponse(value);

    public static implicit operator IviveChemicalProjectionResponse(IviveChemicalNavigatorResponse value) =>
        IviveChemicalNavigatorResponse(value);

    public TResult Match<TResult>(Func<IviveChemicalDetailResponse, TResult> onIviveChemicalDetailResponse,
        Func<IviveChemicalNavigatorResponse, TResult> onIviveChemicalNavigatorResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetIviveChemicalDetailResponse(
                out var iviveChemicalDetailResponseValue) => onIviveChemicalDetailResponse(
                iviveChemicalDetailResponseValue),
            _ when TryGetIviveChemicalNavigatorResponse(
                out var iviveChemicalNavigatorResponseValue) => onIviveChemicalNavigatorResponse(
                iviveChemicalNavigatorResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(IviveChemicalProjectionResponse)} holds no value.")
        };

    public void Match(Action<IviveChemicalDetailResponse> onIviveChemicalDetailResponse,
        Action<IviveChemicalNavigatorResponse> onIviveChemicalNavigatorResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetIviveChemicalDetailResponse(out var iviveChemicalDetailResponseValue)) onIviveChemicalDetailResponse(
            iviveChemicalDetailResponseValue);
        else if (TryGetIviveChemicalNavigatorResponse(
            out var iviveChemicalNavigatorResponseValue)) onIviveChemicalNavigatorResponse(
            iviveChemicalNavigatorResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(IviveChemicalProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(IviveChemicalProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetIviveChemicalDetailResponse(out var value) => other.TryGetIviveChemicalDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetIviveChemicalNavigatorResponse(out var value) => other.TryGetIviveChemicalNavigatorResponse(
                    out var otherValue)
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

        if (TryGetIviveChemicalDetailResponse(out var iviveChemicalDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(iviveChemicalDetailResponseValue);
        }
        else if (TryGetIviveChemicalNavigatorResponse(out var iviveChemicalNavigatorResponseValue))
        {
            hash.Add(1);
            hash.AddValue(iviveChemicalNavigatorResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class IviveChemicalProjectionResponseConverter : JsonConverter<IviveChemicalProjectionResponse>
{
    public override IviveChemicalProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => IviveChemicalProjectionResponse.IviveChemicalDetailResponse(
                root.Deserialize<IviveChemicalDetailResponse>(options)!),
            "cipher-ivive-chemicals" => IviveChemicalProjectionResponse.IviveChemicalNavigatorResponse(
                root.Deserialize<IviveChemicalNavigatorResponse>(options)!),
            _ => IviveChemicalProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        IviveChemicalProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetIviveChemicalDetailResponse(out var iviveChemicalDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, iviveChemicalDetailResponseValue, options);
        }
        else if (value.TryGetIviveChemicalNavigatorResponse(out var iviveChemicalNavigatorResponseValue))
        {
            JsonSerializer.Serialize(writer, iviveChemicalNavigatorResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(IviveChemicalProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
