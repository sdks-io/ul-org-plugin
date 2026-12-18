using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Collection-chemical row looked up by collection id; the projection property selects the variant
/// </summary>
[JsonConverter(typeof(CollectionChemicalByCollectionResponseConverter))]
public record CollectionChemicalByCollectionResponse
{
    private readonly Optional<CollectionChemicalFullResponse> _collectionChemicalFullResponseValue;

    private readonly Optional<CollectionChemicalDetailsResponse> _collectionChemicalDetailsResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private CollectionChemicalByCollectionResponse(Optional<CollectionChemicalFullResponse> collectionChemicalFullResponseValue,
        Optional<CollectionChemicalDetailsResponse> collectionChemicalDetailsResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _collectionChemicalFullResponseValue = collectionChemicalFullResponseValue;
        _collectionChemicalDetailsResponseValue = collectionChemicalDetailsResponseValue;
        _unknownValue = unknownValue;
    }

    public static CollectionChemicalByCollectionResponse CollectionChemicalFullResponse(CollectionChemicalFullResponse value) =>
        new(Optional<CollectionChemicalFullResponse>.Some(value), default, default);

    public static CollectionChemicalByCollectionResponse CollectionChemicalDetailsResponse(CollectionChemicalDetailsResponse value) =>
        new(default, Optional<CollectionChemicalDetailsResponse>.Some(value), default);

    internal static CollectionChemicalByCollectionResponse Unknown(JsonElement value) =>
        new(default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetCollectionChemicalFullResponse([NotNullWhen(true)] out CollectionChemicalFullResponse? value) =>
        _collectionChemicalFullResponseValue.TryGetValue(out value);

    public bool TryGetCollectionChemicalDetailsResponse([NotNullWhen(true)] out CollectionChemicalDetailsResponse? value) =>
        _collectionChemicalDetailsResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator CollectionChemicalByCollectionResponse(CollectionChemicalFullResponse value) =>
        CollectionChemicalFullResponse(value);

    public static implicit operator CollectionChemicalByCollectionResponse(CollectionChemicalDetailsResponse value) =>
        CollectionChemicalDetailsResponse(value);

    public TResult Match<TResult>(Func<CollectionChemicalFullResponse, TResult> onCollectionChemicalFullResponse,
        Func<CollectionChemicalDetailsResponse, TResult> onCollectionChemicalDetailsResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetCollectionChemicalFullResponse(
                out var collectionChemicalFullResponseValue) => onCollectionChemicalFullResponse(
                collectionChemicalFullResponseValue),
            _ when TryGetCollectionChemicalDetailsResponse(
                out var collectionChemicalDetailsResponseValue) => onCollectionChemicalDetailsResponse(
                collectionChemicalDetailsResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException(
                $"{nameof(CollectionChemicalByCollectionResponse)} holds no value.")
        };

    public void Match(Action<CollectionChemicalFullResponse> onCollectionChemicalFullResponse,
        Action<CollectionChemicalDetailsResponse> onCollectionChemicalDetailsResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetCollectionChemicalFullResponse(
            out var collectionChemicalFullResponseValue)) onCollectionChemicalFullResponse(
            collectionChemicalFullResponseValue);
        else if (TryGetCollectionChemicalDetailsResponse(
            out var collectionChemicalDetailsResponseValue)) onCollectionChemicalDetailsResponse(
            collectionChemicalDetailsResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(CollectionChemicalByCollectionResponse)} holds no value.");
    }

    public virtual bool Equals(CollectionChemicalByCollectionResponse? other)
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
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(2);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class CollectionChemicalByCollectionResponseConverter : JsonConverter<CollectionChemicalByCollectionResponse>
{
    public override CollectionChemicalByCollectionResponse Read(ref Utf8JsonReader reader,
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
            "full" => CollectionChemicalByCollectionResponse.CollectionChemicalFullResponse(
                root.Deserialize<CollectionChemicalFullResponse>(options)!),
            "chemicaldetails" => CollectionChemicalByCollectionResponse.CollectionChemicalDetailsResponse(
                root.Deserialize<CollectionChemicalDetailsResponse>(options)!),
            _ => CollectionChemicalByCollectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        CollectionChemicalByCollectionResponse value,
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
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException(
                $"{nameof(CollectionChemicalByCollectionResponse)} contains no valid value to serialize.");
        }
    }
}
