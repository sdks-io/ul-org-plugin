using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<CollectionChemicalByCichemProjection>))]
public sealed class CollectionChemicalByCichemProjection : OpenStringEnum<CollectionChemicalByCichemProjection>
{
    private CollectionChemicalByCichemProjection(string value) : base(value)
    {
    }

    public static readonly CollectionChemicalByCichemProjection Full = new("full");

    public static readonly CollectionChemicalByCichemProjection Chemicaldetails = new("chemicaldetails");

    public static readonly CollectionChemicalByCichemProjection CipherChmCols = new("cipher-chm-cols");

    public static readonly CollectionChemicalByCichemProjection CipherChmColsHisto = new("cipher-chm-cols-histo");

    public static readonly CollectionChemicalByCichemProjection CipherExpCols = new("cipher-exp-cols");

    public static readonly CollectionChemicalByCichemProjection CipherExpColsHisto = new("cipher-exp-cols-histo");

    public static readonly CollectionChemicalByCichemProjection CipherHzdCols = new("cipher-hzd-cols");

    public static readonly CollectionChemicalByCichemProjection CipherHzdColsHisto = new("cipher-hzd-cols-histo");

    public static readonly CollectionChemicalByCichemProjection CipherTkCols = new("cipher-tk-cols");

    public static readonly CollectionChemicalByCichemProjection CipherTkColsHisto = new("cipher-tk-cols-histo");

    public TResult Match<TResult>(Func<TResult> onFull,
        Func<TResult> onChemicaldetails,
        Func<TResult> onCipherChmCols,
        Func<TResult> onCipherChmColsHisto,
        Func<TResult> onCipherExpCols,
        Func<TResult> onCipherExpColsHisto,
        Func<TResult> onCipherHzdCols,
        Func<TResult> onCipherHzdColsHisto,
        Func<TResult> onCipherTkCols,
        Func<TResult> onCipherTkColsHisto,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Full => onFull(),
            _ when this == Chemicaldetails => onChemicaldetails(),
            _ when this == CipherChmCols => onCipherChmCols(),
            _ when this == CipherChmColsHisto => onCipherChmColsHisto(),
            _ when this == CipherExpCols => onCipherExpCols(),
            _ when this == CipherExpColsHisto => onCipherExpColsHisto(),
            _ when this == CipherHzdCols => onCipherHzdCols(),
            _ when this == CipherHzdColsHisto => onCipherHzdColsHisto(),
            _ when this == CipherTkCols => onCipherTkCols(),
            _ when this == CipherTkColsHisto => onCipherTkColsHisto(),
            _ => otherwise(Value)
        };

    public void Match(Action onFull,
        Action onChemicaldetails,
        Action onCipherChmCols,
        Action onCipherChmColsHisto,
        Action onCipherExpCols,
        Action onCipherExpColsHisto,
        Action onCipherHzdCols,
        Action onCipherHzdColsHisto,
        Action onCipherTkCols,
        Action onCipherTkColsHisto,
        Action<string> otherwise)
    {
        if (this == Full) onFull();
        else if (this == Chemicaldetails) onChemicaldetails();
        else if (this == CipherChmCols) onCipherChmCols();
        else if (this == CipherChmColsHisto) onCipherChmColsHisto();
        else if (this == CipherExpCols) onCipherExpCols();
        else if (this == CipherExpColsHisto) onCipherExpColsHisto();
        else if (this == CipherHzdCols) onCipherHzdCols();
        else if (this == CipherHzdColsHisto) onCipherHzdColsHisto();
        else if (this == CipherTkCols) onCipherTkCols();
        else if (this == CipherTkColsHisto) onCipherTkColsHisto();
        else otherwise(Value);
    }
}
