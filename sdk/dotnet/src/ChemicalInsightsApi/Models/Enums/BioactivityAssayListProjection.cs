using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<BioactivityAssayListProjection>))]
public sealed class BioactivityAssayListProjection : OpenStringEnum<BioactivityAssayListProjection>
{
    private BioactivityAssayListProjection(string value) : base(value)
    {
    }

    public static readonly BioactivityAssayListProjection Detail = new("detail");

    public static readonly BioactivityAssayListProjection CipherPotencyAssayList = new("cipher-potency-assay-list");

    public static readonly BioactivityAssayListProjection CipherPotencyTissue = new("cipher-potency-tissue");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherPotencyAssayList,
        Func<TResult> onCipherPotencyTissue,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherPotencyAssayList => onCipherPotencyAssayList(),
            _ when this == CipherPotencyTissue => onCipherPotencyTissue(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherPotencyAssayList,
        Action onCipherPotencyTissue,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherPotencyAssayList) onCipherPotencyAssayList();
        else if (this == CipherPotencyTissue) onCipherPotencyTissue();
        else otherwise(Value);
    }
}
