using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Collection-chemical row looked up by cichem id; the projection property selects the variant
/// </summary>
[JsonConverter(typeof(CollectionChemicalByCichemResponseConverter))]
public record CollectionChemicalByCichemResponse
{
    private readonly Optional<CollectionChemicalFullResponse> _collectionChemicalFullResponseValue;

    private readonly Optional<CollectionChemicalDetailsResponse> _collectionChemicalDetailsResponseValue;

    private readonly Optional<CollectionChemicalNavigatorChmColsResponse> _collectionChemicalNavigatorChmColsResponseValue;

    private readonly Optional<CollectionChemicalNavigatorChmColsHistoResponse> _collectionChemicalNavigatorChmColsHistoResponseValue;

    private readonly Optional<CollectionChemicalNavigatorExpColsResponse> _collectionChemicalNavigatorExpColsResponseValue;

    private readonly Optional<CollectionChemicalNavigatorExpColsHistoResponse> _collectionChemicalNavigatorExpColsHistoResponseValue;

    private readonly Optional<CollectionChemicalNavigatorHzdColsResponse> _collectionChemicalNavigatorHzdColsResponseValue;

    private readonly Optional<CollectionChemicalNavigatorHzdColsHistoResponse> _collectionChemicalNavigatorHzdColsHistoResponseValue;

    private readonly Optional<CollectionChemicalNavigatorTkColsResponse> _collectionChemicalNavigatorTkColsResponseValue;

    private readonly Optional<CollectionChemicalNavigatorTkColsHistoResponse> _collectionChemicalNavigatorTkColsHistoResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private CollectionChemicalByCichemResponse(Optional<CollectionChemicalFullResponse> collectionChemicalFullResponseValue,
        Optional<CollectionChemicalDetailsResponse> collectionChemicalDetailsResponseValue,
        Optional<CollectionChemicalNavigatorChmColsResponse> collectionChemicalNavigatorChmColsResponseValue,
        Optional<CollectionChemicalNavigatorChmColsHistoResponse> collectionChemicalNavigatorChmColsHistoResponseValue,
        Optional<CollectionChemicalNavigatorExpColsResponse> collectionChemicalNavigatorExpColsResponseValue,
        Optional<CollectionChemicalNavigatorExpColsHistoResponse> collectionChemicalNavigatorExpColsHistoResponseValue,
        Optional<CollectionChemicalNavigatorHzdColsResponse> collectionChemicalNavigatorHzdColsResponseValue,
        Optional<CollectionChemicalNavigatorHzdColsHistoResponse> collectionChemicalNavigatorHzdColsHistoResponseValue,
        Optional<CollectionChemicalNavigatorTkColsResponse> collectionChemicalNavigatorTkColsResponseValue,
        Optional<CollectionChemicalNavigatorTkColsHistoResponse> collectionChemicalNavigatorTkColsHistoResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _collectionChemicalFullResponseValue = collectionChemicalFullResponseValue;
        _collectionChemicalDetailsResponseValue = collectionChemicalDetailsResponseValue;
        _collectionChemicalNavigatorChmColsResponseValue = collectionChemicalNavigatorChmColsResponseValue;
        _collectionChemicalNavigatorChmColsHistoResponseValue = collectionChemicalNavigatorChmColsHistoResponseValue;
        _collectionChemicalNavigatorExpColsResponseValue = collectionChemicalNavigatorExpColsResponseValue;
        _collectionChemicalNavigatorExpColsHistoResponseValue = collectionChemicalNavigatorExpColsHistoResponseValue;
        _collectionChemicalNavigatorHzdColsResponseValue = collectionChemicalNavigatorHzdColsResponseValue;
        _collectionChemicalNavigatorHzdColsHistoResponseValue = collectionChemicalNavigatorHzdColsHistoResponseValue;
        _collectionChemicalNavigatorTkColsResponseValue = collectionChemicalNavigatorTkColsResponseValue;
        _collectionChemicalNavigatorTkColsHistoResponseValue = collectionChemicalNavigatorTkColsHistoResponseValue;
        _unknownValue = unknownValue;
    }

    public static CollectionChemicalByCichemResponse CollectionChemicalFullResponse(CollectionChemicalFullResponse value) =>
        new(
            Optional<CollectionChemicalFullResponse>.Some(value),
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

    public static CollectionChemicalByCichemResponse CollectionChemicalDetailsResponse(CollectionChemicalDetailsResponse value) =>
        new(
            default,
            Optional<CollectionChemicalDetailsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorChmColsResponse(CollectionChemicalNavigatorChmColsResponse value) =>
        new(
            default,
            default,
            Optional<CollectionChemicalNavigatorChmColsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorChmColsHistoResponse(CollectionChemicalNavigatorChmColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorChmColsHistoResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorExpColsResponse(CollectionChemicalNavigatorExpColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorExpColsResponse>.Some(value),
            default,
            default,
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorExpColsHistoResponse(CollectionChemicalNavigatorExpColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorExpColsHistoResponse>.Some(value),
            default,
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorHzdColsResponse(CollectionChemicalNavigatorHzdColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorHzdColsResponse>.Some(value),
            default,
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorHzdColsHistoResponse(CollectionChemicalNavigatorHzdColsHistoResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorHzdColsHistoResponse>.Some(value),
            default,
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorTkColsResponse(CollectionChemicalNavigatorTkColsResponse value) =>
        new(
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            default,
            Optional<CollectionChemicalNavigatorTkColsResponse>.Some(value),
            default,
            default);

    public static CollectionChemicalByCichemResponse CollectionChemicalNavigatorTkColsHistoResponse(CollectionChemicalNavigatorTkColsHistoResponse value) =>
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
            Optional<CollectionChemicalNavigatorTkColsHistoResponse>.Some(value),
            default);

    internal static CollectionChemicalByCichemResponse Unknown(JsonElement value) =>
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
            Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetCollectionChemicalFullResponse([NotNullWhen(true)] out CollectionChemicalFullResponse? value) =>
        _collectionChemicalFullResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalDetailsResponse([NotNullWhen(true)] out CollectionChemicalDetailsResponse? value) =>
        _collectionChemicalDetailsResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorChmColsResponse([NotNullWhen(true)] out CollectionChemicalNavigatorChmColsResponse? value) =>
        _collectionChemicalNavigatorChmColsResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorChmColsHistoResponse([NotNullWhen(true)] out CollectionChemicalNavigatorChmColsHistoResponse? value) =>
        _collectionChemicalNavigatorChmColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorExpColsResponse([NotNullWhen(true)] out CollectionChemicalNavigatorExpColsResponse? value) =>
        _collectionChemicalNavigatorExpColsResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorExpColsHistoResponse([NotNullWhen(true)] out CollectionChemicalNavigatorExpColsHistoResponse? value) =>
        _collectionChemicalNavigatorExpColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorHzdColsResponse([NotNullWhen(true)] out CollectionChemicalNavigatorHzdColsResponse? value) =>
        _collectionChemicalNavigatorHzdColsResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorHzdColsHistoResponse([NotNullWhen(true)] out CollectionChemicalNavigatorHzdColsHistoResponse? value) =>
        _collectionChemicalNavigatorHzdColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorTkColsResponse([NotNullWhen(true)] out CollectionChemicalNavigatorTkColsResponse? value) =>
        _collectionChemicalNavigatorTkColsResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalNavigatorTkColsHistoResponse([NotNullWhen(true)] out CollectionChemicalNavigatorTkColsHistoResponse? value) =>
        _collectionChemicalNavigatorTkColsHistoResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalFullResponse value) =>
        CollectionChemicalFullResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalDetailsResponse value) =>
        CollectionChemicalDetailsResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorChmColsResponse value) =>
        CollectionChemicalNavigatorChmColsResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorChmColsHistoResponse value) =>
        CollectionChemicalNavigatorChmColsHistoResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorExpColsResponse value) =>
        CollectionChemicalNavigatorExpColsResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorExpColsHistoResponse value) =>
        CollectionChemicalNavigatorExpColsHistoResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorHzdColsResponse value) =>
        CollectionChemicalNavigatorHzdColsResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorHzdColsHistoResponse value) =>
        CollectionChemicalNavigatorHzdColsHistoResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorTkColsResponse value) =>
        CollectionChemicalNavigatorTkColsResponse(value);

    public static implicit operator CollectionChemicalByCichemResponse(CollectionChemicalNavigatorTkColsHistoResponse value) =>
        CollectionChemicalNavigatorTkColsHistoResponse(value);

    public TResult Match<TResult>(Func<CollectionChemicalFullResponse, TResult> onCollectionChemicalFullResponse,
        Func<CollectionChemicalDetailsResponse, TResult> onCollectionChemicalDetailsResponse,
        Func<CollectionChemicalNavigatorChmColsResponse, TResult> onCollectionChemicalNavigatorChmColsResponse,
        Func<CollectionChemicalNavigatorChmColsHistoResponse, TResult> onCollectionChemicalNavigatorChmColsHistoResponse,
        Func<CollectionChemicalNavigatorExpColsResponse, TResult> onCollectionChemicalNavigatorExpColsResponse,
        Func<CollectionChemicalNavigatorExpColsHistoResponse, TResult> onCollectionChemicalNavigatorExpColsHistoResponse,
        Func<CollectionChemicalNavigatorHzdColsResponse, TResult> onCollectionChemicalNavigatorHzdColsResponse,
        Func<CollectionChemicalNavigatorHzdColsHistoResponse, TResult> onCollectionChemicalNavigatorHzdColsHistoResponse,
        Func<CollectionChemicalNavigatorTkColsResponse, TResult> onCollectionChemicalNavigatorTkColsResponse,
        Func<CollectionChemicalNavigatorTkColsHistoResponse, TResult> onCollectionChemicalNavigatorTkColsHistoResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetCollectionChemicalFullResponse(
                out var collectionChemicalFullResponseValue) => onCollectionChemicalFullResponse(
                collectionChemicalFullResponseValue),
            _ when TryGetCollectionChemicalDetailsResponse(
                out var collectionChemicalDetailsResponseValue) => onCollectionChemicalDetailsResponse(
                collectionChemicalDetailsResponseValue),
            _ when TryGetCollectionChemicalNavigatorChmColsResponse(
                out var collectionChemicalNavigatorChmColsResponseValue) => onCollectionChemicalNavigatorChmColsResponse(
                collectionChemicalNavigatorChmColsResponseValue),
            _ when TryGetCollectionChemicalNavigatorChmColsHistoResponse(
                out var collectionChemicalNavigatorChmColsHistoResponseValue) => onCollectionChemicalNavigatorChmColsHistoResponse(
                collectionChemicalNavigatorChmColsHistoResponseValue),
            _ when TryGetCollectionChemicalNavigatorExpColsResponse(
                out var collectionChemicalNavigatorExpColsResponseValue) => onCollectionChemicalNavigatorExpColsResponse(
                collectionChemicalNavigatorExpColsResponseValue),
            _ when TryGetCollectionChemicalNavigatorExpColsHistoResponse(
                out var collectionChemicalNavigatorExpColsHistoResponseValue) => onCollectionChemicalNavigatorExpColsHistoResponse(
                collectionChemicalNavigatorExpColsHistoResponseValue),
            _ when TryGetCollectionChemicalNavigatorHzdColsResponse(
                out var collectionChemicalNavigatorHzdColsResponseValue) => onCollectionChemicalNavigatorHzdColsResponse(
                collectionChemicalNavigatorHzdColsResponseValue),
            _ when TryGetCollectionChemicalNavigatorHzdColsHistoResponse(
                out var collectionChemicalNavigatorHzdColsHistoResponseValue) => onCollectionChemicalNavigatorHzdColsHistoResponse(
                collectionChemicalNavigatorHzdColsHistoResponseValue),
            _ when TryGetCollectionChemicalNavigatorTkColsResponse(
                out var collectionChemicalNavigatorTkColsResponseValue) => onCollectionChemicalNavigatorTkColsResponse(
                collectionChemicalNavigatorTkColsResponseValue),
            _ when TryGetCollectionChemicalNavigatorTkColsHistoResponse(
                out var collectionChemicalNavigatorTkColsHistoResponseValue) => onCollectionChemicalNavigatorTkColsHistoResponse(
                collectionChemicalNavigatorTkColsHistoResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(CollectionChemicalByCichemResponse)} holds no value.")
        };

    public void Match(Action<CollectionChemicalFullResponse> onCollectionChemicalFullResponse,
        Action<CollectionChemicalDetailsResponse> onCollectionChemicalDetailsResponse,
        Action<CollectionChemicalNavigatorChmColsResponse> onCollectionChemicalNavigatorChmColsResponse,
        Action<CollectionChemicalNavigatorChmColsHistoResponse> onCollectionChemicalNavigatorChmColsHistoResponse,
        Action<CollectionChemicalNavigatorExpColsResponse> onCollectionChemicalNavigatorExpColsResponse,
        Action<CollectionChemicalNavigatorExpColsHistoResponse> onCollectionChemicalNavigatorExpColsHistoResponse,
        Action<CollectionChemicalNavigatorHzdColsResponse> onCollectionChemicalNavigatorHzdColsResponse,
        Action<CollectionChemicalNavigatorHzdColsHistoResponse> onCollectionChemicalNavigatorHzdColsHistoResponse,
        Action<CollectionChemicalNavigatorTkColsResponse> onCollectionChemicalNavigatorTkColsResponse,
        Action<CollectionChemicalNavigatorTkColsHistoResponse> onCollectionChemicalNavigatorTkColsHistoResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetCollectionChemicalFullResponse(
            out var collectionChemicalFullResponseValue)) onCollectionChemicalFullResponse(
            collectionChemicalFullResponseValue);
        else if (TryGetCollectionChemicalDetailsResponse(
            out var collectionChemicalDetailsResponseValue)) onCollectionChemicalDetailsResponse(
            collectionChemicalDetailsResponseValue);
        else if (TryGetCollectionChemicalNavigatorChmColsResponse(
            out var collectionChemicalNavigatorChmColsResponseValue)) onCollectionChemicalNavigatorChmColsResponse(
            collectionChemicalNavigatorChmColsResponseValue);
        else if (TryGetCollectionChemicalNavigatorChmColsHistoResponse(
            out var collectionChemicalNavigatorChmColsHistoResponseValue)) onCollectionChemicalNavigatorChmColsHistoResponse(
            collectionChemicalNavigatorChmColsHistoResponseValue);
        else if (TryGetCollectionChemicalNavigatorExpColsResponse(
            out var collectionChemicalNavigatorExpColsResponseValue)) onCollectionChemicalNavigatorExpColsResponse(
            collectionChemicalNavigatorExpColsResponseValue);
        else if (TryGetCollectionChemicalNavigatorExpColsHistoResponse(
            out var collectionChemicalNavigatorExpColsHistoResponseValue)) onCollectionChemicalNavigatorExpColsHistoResponse(
            collectionChemicalNavigatorExpColsHistoResponseValue);
        else if (TryGetCollectionChemicalNavigatorHzdColsResponse(
            out var collectionChemicalNavigatorHzdColsResponseValue)) onCollectionChemicalNavigatorHzdColsResponse(
            collectionChemicalNavigatorHzdColsResponseValue);
        else if (TryGetCollectionChemicalNavigatorHzdColsHistoResponse(
            out var collectionChemicalNavigatorHzdColsHistoResponseValue)) onCollectionChemicalNavigatorHzdColsHistoResponse(
            collectionChemicalNavigatorHzdColsHistoResponseValue);
        else if (TryGetCollectionChemicalNavigatorTkColsResponse(
            out var collectionChemicalNavigatorTkColsResponseValue)) onCollectionChemicalNavigatorTkColsResponse(
            collectionChemicalNavigatorTkColsResponseValue);
        else if (TryGetCollectionChemicalNavigatorTkColsHistoResponse(
            out var collectionChemicalNavigatorTkColsHistoResponseValue)) onCollectionChemicalNavigatorTkColsHistoResponse(
            collectionChemicalNavigatorTkColsHistoResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(CollectionChemicalByCichemResponse)} holds no value.");
    }

    public virtual bool Equals(CollectionChemicalByCichemResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetCollectionChemicalFullResponse(out var value) => other.TryGetCollectionChemicalFullResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalDetailsResponse(
                out var value) => other.TryGetCollectionChemicalDetailsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorChmColsResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorChmColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorChmColsHistoResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorChmColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorExpColsResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorExpColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorExpColsHistoResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorExpColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorHzdColsResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorHzdColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorHzdColsHistoResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorHzdColsHistoResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorTkColsResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorTkColsResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetCollectionChemicalNavigatorTkColsHistoResponse(
                out var value) => other.TryGetCollectionChemicalNavigatorTkColsHistoResponse(out var otherValue)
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

        if (TryGetCollectionChemicalFullResponse(out var collectionChemicalFullResponseValue))
        {
            hash.Add(0);
            hash.AddValue(collectionChemicalFullResponseValue);
        }
        else if (TryGetCollectionChemicalDetailsResponse(out var collectionChemicalDetailsResponseValue))
        {
            hash.Add(1);
            hash.AddValue(collectionChemicalDetailsResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorChmColsResponse(
            out var collectionChemicalNavigatorChmColsResponseValue))
        {
            hash.Add(2);
            hash.AddValue(collectionChemicalNavigatorChmColsResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorChmColsHistoResponse(
            out var collectionChemicalNavigatorChmColsHistoResponseValue))
        {
            hash.Add(3);
            hash.AddValue(collectionChemicalNavigatorChmColsHistoResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorExpColsResponse(
            out var collectionChemicalNavigatorExpColsResponseValue))
        {
            hash.Add(4);
            hash.AddValue(collectionChemicalNavigatorExpColsResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorExpColsHistoResponse(
            out var collectionChemicalNavigatorExpColsHistoResponseValue))
        {
            hash.Add(5);
            hash.AddValue(collectionChemicalNavigatorExpColsHistoResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorHzdColsResponse(
            out var collectionChemicalNavigatorHzdColsResponseValue))
        {
            hash.Add(6);
            hash.AddValue(collectionChemicalNavigatorHzdColsResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorHzdColsHistoResponse(
            out var collectionChemicalNavigatorHzdColsHistoResponseValue))
        {
            hash.Add(7);
            hash.AddValue(collectionChemicalNavigatorHzdColsHistoResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorTkColsResponse(
            out var collectionChemicalNavigatorTkColsResponseValue))
        {
            hash.Add(8);
            hash.AddValue(collectionChemicalNavigatorTkColsResponseValue);
        }
        else if (TryGetCollectionChemicalNavigatorTkColsHistoResponse(
            out var collectionChemicalNavigatorTkColsHistoResponseValue))
        {
            hash.Add(9);
            hash.AddValue(collectionChemicalNavigatorTkColsHistoResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(10);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class CollectionChemicalByCichemResponseConverter : JsonConverter<CollectionChemicalByCichemResponse>
{
    public override CollectionChemicalByCichemResponse Read(ref Utf8JsonReader reader,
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
            "full" => CollectionChemicalByCichemResponse.CollectionChemicalFullResponse(
                root.Deserialize<CollectionChemicalFullResponse>(options)!),
            "chemicaldetails" => CollectionChemicalByCichemResponse.CollectionChemicalDetailsResponse(
                root.Deserialize<CollectionChemicalDetailsResponse>(options)!),
            "cipher-chm-cols" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorChmColsResponse(
                root.Deserialize<CollectionChemicalNavigatorChmColsResponse>(options)!),
            "cipher-chm-cols-histo" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorChmColsHistoResponse(
                root.Deserialize<CollectionChemicalNavigatorChmColsHistoResponse>(options)!),
            "cipher-exp-cols" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorExpColsResponse(
                root.Deserialize<CollectionChemicalNavigatorExpColsResponse>(options)!),
            "cipher-exp-cols-histo" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorExpColsHistoResponse(
                root.Deserialize<CollectionChemicalNavigatorExpColsHistoResponse>(options)!),
            "cipher-hzd-cols" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorHzdColsResponse(
                root.Deserialize<CollectionChemicalNavigatorHzdColsResponse>(options)!),
            "cipher-hzd-cols-histo" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorHzdColsHistoResponse(
                root.Deserialize<CollectionChemicalNavigatorHzdColsHistoResponse>(options)!),
            "cipher-tk-cols" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorTkColsResponse(
                root.Deserialize<CollectionChemicalNavigatorTkColsResponse>(options)!),
            "cipher-tk-cols-histo" => CollectionChemicalByCichemResponse.CollectionChemicalNavigatorTkColsHistoResponse(
                root.Deserialize<CollectionChemicalNavigatorTkColsHistoResponse>(options)!),
            _ => CollectionChemicalByCichemResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        CollectionChemicalByCichemResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetCollectionChemicalFullResponse(out var collectionChemicalFullResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalFullResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalDetailsResponse(out var collectionChemicalDetailsResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalDetailsResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorChmColsResponse(
            out var collectionChemicalNavigatorChmColsResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorChmColsResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorChmColsHistoResponse(
            out var collectionChemicalNavigatorChmColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorChmColsHistoResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorExpColsResponse(
            out var collectionChemicalNavigatorExpColsResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorExpColsResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorExpColsHistoResponse(
            out var collectionChemicalNavigatorExpColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorExpColsHistoResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorHzdColsResponse(
            out var collectionChemicalNavigatorHzdColsResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorHzdColsResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorHzdColsHistoResponse(
            out var collectionChemicalNavigatorHzdColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorHzdColsHistoResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorTkColsResponse(
            out var collectionChemicalNavigatorTkColsResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorTkColsResponseValue, options);
        }
        else if (value.TryGetCollectionChemicalNavigatorTkColsHistoResponse(
            out var collectionChemicalNavigatorTkColsHistoResponseValue))
        {
            JsonSerializer.Serialize(writer, collectionChemicalNavigatorTkColsHistoResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(CollectionChemicalByCichemResponse)} contains no valid value to serialize.");
        }
    }
}
