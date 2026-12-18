using System;
using System.Diagnostics.CodeAnalysis;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models.OneOf;

/// <summary>
/// Production use row for search by chemical ID; the projection property selects the variant.
/// </summary>
[JsonConverter(typeof(ProductionUseProjectionResponseConverter))]
public record ProductionUseProjectionResponse
{
    private readonly Optional<ProductionUseDetailResponse> _productionUseDetailResponseValue;

    private readonly Optional<NavigatorEmissionSummaryResponse> _navigatorEmissionSummaryResponseValue;

    private readonly Optional<NavigatorProdVolResponse> _navigatorProdVolResponseValue;

    private readonly Optional<UnknownArm> _unknownValue;

    private ProductionUseProjectionResponse(Optional<ProductionUseDetailResponse> productionUseDetailResponseValue,
        Optional<NavigatorEmissionSummaryResponse> navigatorEmissionSummaryResponseValue,
        Optional<NavigatorProdVolResponse> navigatorProdVolResponseValue,
        Optional<UnknownArm> unknownValue)
    {
        _productionUseDetailResponseValue = productionUseDetailResponseValue;
        _navigatorEmissionSummaryResponseValue = navigatorEmissionSummaryResponseValue;
        _navigatorProdVolResponseValue = navigatorProdVolResponseValue;
        _unknownValue = unknownValue;
    }

    public static ProductionUseProjectionResponse ProductionUseDetailResponse(ProductionUseDetailResponse value) =>
        new(Optional<ProductionUseDetailResponse>.Some(value), default, default, default);

    public static ProductionUseProjectionResponse NavigatorEmissionSummaryResponse(NavigatorEmissionSummaryResponse value) =>
        new(default, Optional<NavigatorEmissionSummaryResponse>.Some(value), default, default);

    public static ProductionUseProjectionResponse NavigatorProdVolResponse(NavigatorProdVolResponse value) =>
        new(default, default, Optional<NavigatorProdVolResponse>.Some(value), default);

    internal static ProductionUseProjectionResponse Unknown(JsonElement value) =>
        new(default, default, default, Optional<UnknownArm>.Some(new UnknownArm(value)));

    public bool TryGetProductionUseDetailResponse([NotNullWhen(true)] out ProductionUseDetailResponse? value) =>
        _productionUseDetailResponseValue.TryGetValue(out value);

    public bool TryGetNavigatorEmissionSummaryResponse([NotNullWhen(true)] out NavigatorEmissionSummaryResponse? value) =>
        _navigatorEmissionSummaryResponseValue.TryGetValue(out value);

    public bool TryGetNavigatorProdVolResponse([NotNullWhen(true)] out NavigatorProdVolResponse? value) =>
        _navigatorProdVolResponseValue.TryGetValue(out value);

    public bool TryGetUnknown(out JsonElement value) => _unknownValue.TryGetValue(out value);

    public static implicit operator ProductionUseProjectionResponse(ProductionUseDetailResponse value) =>
        ProductionUseDetailResponse(value);

    public static implicit operator ProductionUseProjectionResponse(NavigatorEmissionSummaryResponse value) =>
        NavigatorEmissionSummaryResponse(value);

    public static implicit operator ProductionUseProjectionResponse(NavigatorProdVolResponse value) =>
        NavigatorProdVolResponse(value);

    public TResult Match<TResult>(Func<ProductionUseDetailResponse, TResult> onProductionUseDetailResponse,
        Func<NavigatorEmissionSummaryResponse, TResult> onNavigatorEmissionSummaryResponse,
        Func<NavigatorProdVolResponse, TResult> onNavigatorProdVolResponse,
        Func<JsonElement, TResult> otherwise) =>
        this switch
        {
            _ when TryGetProductionUseDetailResponse(
                out var productionUseDetailResponseValue) => onProductionUseDetailResponse(
                productionUseDetailResponseValue),
            _ when TryGetNavigatorEmissionSummaryResponse(
                out var navigatorEmissionSummaryResponseValue) => onNavigatorEmissionSummaryResponse(
                navigatorEmissionSummaryResponseValue),
            _ when TryGetNavigatorProdVolResponse(out var navigatorProdVolResponseValue) => onNavigatorProdVolResponse(
                navigatorProdVolResponseValue),
            _ when TryGetUnknown(out var unknownValue) => otherwise(unknownValue),
            _ => throw new InvalidOperationException($"{nameof(ProductionUseProjectionResponse)} holds no value.")
        };

    public void Match(Action<ProductionUseDetailResponse> onProductionUseDetailResponse,
        Action<NavigatorEmissionSummaryResponse> onNavigatorEmissionSummaryResponse,
        Action<NavigatorProdVolResponse> onNavigatorProdVolResponse,
        Action<JsonElement> otherwise)
    {
        if (TryGetProductionUseDetailResponse(out var productionUseDetailResponseValue)) onProductionUseDetailResponse(
            productionUseDetailResponseValue);
        else if (TryGetNavigatorEmissionSummaryResponse(
            out var navigatorEmissionSummaryResponseValue)) onNavigatorEmissionSummaryResponse(
            navigatorEmissionSummaryResponseValue);
        else if (TryGetNavigatorProdVolResponse(out var navigatorProdVolResponseValue)) onNavigatorProdVolResponse(
            navigatorProdVolResponseValue);
        else if (TryGetUnknown(out var unknownValue)) otherwise(unknownValue);
        else throw new InvalidOperationException($"{nameof(ProductionUseProjectionResponse)} holds no value.");
    }

    public virtual bool Equals(ProductionUseProjectionResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return this switch
        {
            _ when TryGetProductionUseDetailResponse(out var value) => other.TryGetProductionUseDetailResponse(
                    out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetNavigatorEmissionSummaryResponse(
                out var value) => other.TryGetNavigatorEmissionSummaryResponse(out var otherValue)
                && value.ValueEquals(otherValue),
            _ when TryGetNavigatorProdVolResponse(out var value) => other.TryGetNavigatorProdVolResponse(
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

        if (TryGetProductionUseDetailResponse(out var productionUseDetailResponseValue))
        {
            hash.Add(0);
            hash.AddValue(productionUseDetailResponseValue);
        }
        else if (TryGetNavigatorEmissionSummaryResponse(out var navigatorEmissionSummaryResponseValue))
        {
            hash.Add(1);
            hash.AddValue(navigatorEmissionSummaryResponseValue);
        }
        else if (TryGetNavigatorProdVolResponse(out var navigatorProdVolResponseValue))
        {
            hash.Add(2);
            hash.AddValue(navigatorProdVolResponseValue);
        }
        else if (TryGetUnknown(out var unknownValue))
        {
            hash.Add(3);
            hash.AddValue(unknownValue);
        }

        return hash.ToHashCode();
    }
}

file sealed class ProductionUseProjectionResponseConverter : JsonConverter<ProductionUseProjectionResponse>
{
    public override ProductionUseProjectionResponse Read(ref Utf8JsonReader reader,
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
            "detail" => ProductionUseProjectionResponse.ProductionUseDetailResponse(
                root.Deserialize<ProductionUseDetailResponse>(options)!),
            "cipher-emission-summary" => ProductionUseProjectionResponse.NavigatorEmissionSummaryResponse(
                root.Deserialize<NavigatorEmissionSummaryResponse>(options)!),
            "cipher-prod-vol" => ProductionUseProjectionResponse.NavigatorProdVolResponse(
                root.Deserialize<NavigatorProdVolResponse>(options)!),
            _ => ProductionUseProjectionResponse.Unknown(root)
        };
    }

    public override void Write(Utf8JsonWriter writer,
        ProductionUseProjectionResponse value,
        JsonSerializerOptions options)
    {
        if (value.TryGetProductionUseDetailResponse(out var productionUseDetailResponseValue))
        {
            JsonSerializer.Serialize(writer, productionUseDetailResponseValue, options);
        }
        else if (value.TryGetNavigatorEmissionSummaryResponse(out var navigatorEmissionSummaryResponseValue))
        {
            JsonSerializer.Serialize(writer, navigatorEmissionSummaryResponseValue, options);
        }
        else if (value.TryGetNavigatorProdVolResponse(out var navigatorProdVolResponseValue))
        {
            JsonSerializer.Serialize(writer, navigatorProdVolResponseValue, options);
        }
        else if (value.TryGetUnknown(out var unknownValue))
        {
            unknownValue.WriteTo(writer);
        }
        else
        {
            throw new JsonException($"{nameof(ProductionUseProjectionResponse)} contains no valid value to serialize.");
        }
    }
}
