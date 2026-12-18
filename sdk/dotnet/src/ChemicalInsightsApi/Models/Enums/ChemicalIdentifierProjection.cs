using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ChemicalIdentifierProjection>))]
public sealed class ChemicalIdentifierProjection : OpenStringEnum<ChemicalIdentifierProjection>
{
    private ChemicalIdentifierProjection(string value) : base(value)
    {
    }

    public static readonly ChemicalIdentifierProjection Full = new("full");

    public static readonly ChemicalIdentifierProjection Header = new("header");

    public static readonly ChemicalIdentifierProjection Synonyms = new("synonyms");

    public TResult Match<TResult>(Func<TResult> onFull,
        Func<TResult> onHeader,
        Func<TResult> onSynonyms,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Full => onFull(),
            _ when this == Header => onHeader(),
            _ when this == Synonyms => onSynonyms(),
            _ => otherwise(Value)
        };

    public void Match(Action onFull, Action onHeader, Action onSynonyms, Action<string> otherwise)
    {
        if (this == Full) onFull();
        else if (this == Header) onHeader();
        else if (this == Synonyms) onSynonyms();
        else otherwise(Value);
    }
}
