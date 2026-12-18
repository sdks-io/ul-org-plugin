using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<IntakePredictionLookupProjection>))]
public sealed class IntakePredictionLookupProjection : OpenStringEnum<IntakePredictionLookupProjection>
{
    private IntakePredictionLookupProjection(string value) : base(value)
    {
    }

    public static readonly IntakePredictionLookupProjection Detail = new("detail");

    public static readonly IntakePredictionLookupProjection Seem3ConsensusPathTiles = new("seem3-consensus-path-tiles");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onSeem3ConsensusPathTiles,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == Seem3ConsensusPathTiles => onSeem3ConsensusPathTiles(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onSeem3ConsensusPathTiles, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == Seem3ConsensusPathTiles) onSeem3ConsensusPathTiles();
        else otherwise(Value);
    }
}
