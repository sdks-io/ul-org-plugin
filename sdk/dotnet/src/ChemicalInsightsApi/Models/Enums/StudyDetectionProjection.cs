using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<StudyDetectionProjection>))]
public sealed class StudyDetectionProjection : OpenStringEnum<StudyDetectionProjection>
{
    private StudyDetectionProjection(string value) : base(value)
    {
    }

    public static readonly StudyDetectionProjection Detail = new("detail");

    public static readonly StudyDetectionProjection CipherGrpPopBySource = new("cipher-grp-pop-by-source");

    public static readonly StudyDetectionProjection CipherGrpPopByCountry = new("cipher-grp-pop-by-country");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherGrpPopBySource,
        Func<TResult> onCipherGrpPopByCountry,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherGrpPopBySource => onCipherGrpPopBySource(),
            _ when this == CipherGrpPopByCountry => onCipherGrpPopByCountry(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherGrpPopBySource,
        Action onCipherGrpPopByCountry,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherGrpPopBySource) onCipherGrpPopBySource();
        else if (this == CipherGrpPopByCountry) onCipherGrpPopByCountry();
        else otherwise(Value);
    }
}
