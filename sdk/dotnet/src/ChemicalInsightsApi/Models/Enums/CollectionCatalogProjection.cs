using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<CollectionCatalogProjection>))]
public sealed class CollectionCatalogProjection : OpenStringEnum<CollectionCatalogProjection>
{
    private CollectionCatalogProjection(string value) : base(value)
    {
    }

    public static readonly CollectionCatalogProjection Standard = new("standard");

    public static readonly CollectionCatalogProjection Full = new("full");

    public static readonly CollectionCatalogProjection CipherChmColsHisto = new("cipher-chm-cols-histo");

    public static readonly CollectionCatalogProjection CipherChmCols = new("cipher-chm-cols");

    public static readonly CollectionCatalogProjection CipherExpCols = new("cipher-exp-cols");

    public static readonly CollectionCatalogProjection CipherExpColsHisto = new("cipher-exp-cols-histo");

    public static readonly CollectionCatalogProjection CipherExpThmb = new("cipher-exp-thmb");

    public static readonly CollectionCatalogProjection CipherHzdColsHisto = new("cipher-hzd-cols-histo");

    public static readonly CollectionCatalogProjection CipherHzdCols = new("cipher-hzd-cols");

    public static readonly CollectionCatalogProjection CipherHzdThmb = new("cipher-hzd-thmb");

    public static readonly CollectionCatalogProjection CipherTkColsHisto = new("cipher-tk-cols-histo");

    public static readonly CollectionCatalogProjection CipherTkCols = new("cipher-tk-cols");

    public static readonly CollectionCatalogProjection CipherTkThmb = new("cipher-tk-thmb");

    public TResult Match<TResult>(Func<TResult> onStandard,
        Func<TResult> onFull,
        Func<TResult> onCipherChmColsHisto,
        Func<TResult> onCipherChmCols,
        Func<TResult> onCipherExpCols,
        Func<TResult> onCipherExpColsHisto,
        Func<TResult> onCipherExpThmb,
        Func<TResult> onCipherHzdColsHisto,
        Func<TResult> onCipherHzdCols,
        Func<TResult> onCipherHzdThmb,
        Func<TResult> onCipherTkColsHisto,
        Func<TResult> onCipherTkCols,
        Func<TResult> onCipherTkThmb,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Standard => onStandard(),
            _ when this == Full => onFull(),
            _ when this == CipherChmColsHisto => onCipherChmColsHisto(),
            _ when this == CipherChmCols => onCipherChmCols(),
            _ when this == CipherExpCols => onCipherExpCols(),
            _ when this == CipherExpColsHisto => onCipherExpColsHisto(),
            _ when this == CipherExpThmb => onCipherExpThmb(),
            _ when this == CipherHzdColsHisto => onCipherHzdColsHisto(),
            _ when this == CipherHzdCols => onCipherHzdCols(),
            _ when this == CipherHzdThmb => onCipherHzdThmb(),
            _ when this == CipherTkColsHisto => onCipherTkColsHisto(),
            _ when this == CipherTkCols => onCipherTkCols(),
            _ when this == CipherTkThmb => onCipherTkThmb(),
            _ => otherwise(Value)
        };

    public void Match(Action onStandard,
        Action onFull,
        Action onCipherChmColsHisto,
        Action onCipherChmCols,
        Action onCipherExpCols,
        Action onCipherExpColsHisto,
        Action onCipherExpThmb,
        Action onCipherHzdColsHisto,
        Action onCipherHzdCols,
        Action onCipherHzdThmb,
        Action onCipherTkColsHisto,
        Action onCipherTkCols,
        Action onCipherTkThmb,
        Action<string> otherwise)
    {
        if (this == Standard) onStandard();
        else if (this == Full) onFull();
        else if (this == CipherChmColsHisto) onCipherChmColsHisto();
        else if (this == CipherChmCols) onCipherChmCols();
        else if (this == CipherExpCols) onCipherExpCols();
        else if (this == CipherExpColsHisto) onCipherExpColsHisto();
        else if (this == CipherExpThmb) onCipherExpThmb();
        else if (this == CipherHzdColsHisto) onCipherHzdColsHisto();
        else if (this == CipherHzdCols) onCipherHzdCols();
        else if (this == CipherHzdThmb) onCipherHzdThmb();
        else if (this == CipherTkColsHisto) onCipherTkColsHisto();
        else if (this == CipherTkCols) onCipherTkCols();
        else if (this == CipherTkThmb) onCipherTkThmb();
        else otherwise(Value);
    }
}
