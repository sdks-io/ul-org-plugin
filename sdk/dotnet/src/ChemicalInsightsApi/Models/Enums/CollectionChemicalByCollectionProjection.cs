using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<CollectionChemicalByCollectionProjection>))]
public sealed class CollectionChemicalByCollectionProjection : OpenStringEnum<CollectionChemicalByCollectionProjection>
{
    private CollectionChemicalByCollectionProjection(string value) : base(value)
    {
    }

    public static readonly CollectionChemicalByCollectionProjection Full = new("full");

    public static readonly CollectionChemicalByCollectionProjection Chemicaldetails = new("chemicaldetails");

    public TResult Match<TResult>(Func<TResult> onFull,
        Func<TResult> onChemicaldetails,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Full => onFull(),
            _ when this == Chemicaldetails => onChemicaldetails(),
            _ => otherwise(Value)
        };

    public void Match(Action onFull, Action onChemicaldetails, Action<string> otherwise)
    {
        if (this == Full) onFull();
        else if (this == Chemicaldetails) onChemicaldetails();
        else otherwise(Value);
    }
}
