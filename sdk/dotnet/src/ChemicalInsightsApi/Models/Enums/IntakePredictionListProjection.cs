using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<IntakePredictionListProjection>))]
public sealed class IntakePredictionListProjection : OpenStringEnum<IntakePredictionListProjection>
{
    private IntakePredictionListProjection(string value) : base(value)
    {
    }

    public static readonly IntakePredictionListProjection Seem3ConsensusHisto = new("seem3-consensus-histo");

    public TResult Match<TResult>(Func<TResult> onSeem3ConsensusHisto, Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Seem3ConsensusHisto => onSeem3ConsensusHisto(),
            _ => otherwise(Value)
        };

    public void Match(Action onSeem3ConsensusHisto, Action<string> otherwise)
    {
        if (this == Seem3ConsensusHisto) onSeem3ConsensusHisto();
        else otherwise(Value);
    }
}
