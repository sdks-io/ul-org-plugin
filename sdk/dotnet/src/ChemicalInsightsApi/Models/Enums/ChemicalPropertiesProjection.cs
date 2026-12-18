using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ChemicalPropertiesProjection>))]
public sealed class ChemicalPropertiesProjection : OpenStringEnum<ChemicalPropertiesProjection>
{
    private ChemicalPropertiesProjection(string value) : base(value)
    {
    }

    public static readonly ChemicalPropertiesProjection CipherChemProps = new("cipher-chem-props");

    public TResult Match<TResult>(Func<TResult> onCipherChemProps, Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == CipherChemProps => onCipherChemProps(),
            _ => otherwise(Value)
        };

    public void Match(Action onCipherChemProps, Action<string> otherwise)
    {
        if (this == CipherChemProps) onCipherChemProps();
        else otherwise(Value);
    }
}
