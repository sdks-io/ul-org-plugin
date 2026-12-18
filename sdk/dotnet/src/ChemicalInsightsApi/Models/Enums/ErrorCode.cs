using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

/// <summary>
/// Stable machine-readable error code.
/// </summary>
[JsonConverter(typeof(StringEnumConverter<ErrorCode>))]
public sealed class ErrorCode : OpenStringEnum<ErrorCode>
{
    private ErrorCode(string value) : base(value)
    {
    }

    public static readonly ErrorCode Conflict = new("CONFLICT");

    public static readonly ErrorCode InternalError = new("INTERNAL_ERROR");

    public static readonly ErrorCode InvalidProjection = new("INVALID_PROJECTION");

    public static readonly ErrorCode NotFound = new("NOT_FOUND");

    public static readonly ErrorCode PayloadTooLarge = new("PAYLOAD_TOO_LARGE");

    public static readonly ErrorCode SmilesUnavailable = new("SMILES_UNAVAILABLE");

    public static readonly ErrorCode SubstructureNotFound = new("SUBSTRUCTURE_NOT_FOUND");

    public static readonly ErrorCode UnsupportedMediaType = new("UNSUPPORTED_MEDIA_TYPE");

    public static readonly ErrorCode ValidationError = new("VALIDATION_ERROR");

    public TResult Match<TResult>(Func<TResult> onConflict,
        Func<TResult> onInternalError,
        Func<TResult> onInvalidProjection,
        Func<TResult> onNotFound,
        Func<TResult> onPayloadTooLarge,
        Func<TResult> onSmilesUnavailable,
        Func<TResult> onSubstructureNotFound,
        Func<TResult> onUnsupportedMediaType,
        Func<TResult> onValidationError,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Conflict => onConflict(),
            _ when this == InternalError => onInternalError(),
            _ when this == InvalidProjection => onInvalidProjection(),
            _ when this == NotFound => onNotFound(),
            _ when this == PayloadTooLarge => onPayloadTooLarge(),
            _ when this == SmilesUnavailable => onSmilesUnavailable(),
            _ when this == SubstructureNotFound => onSubstructureNotFound(),
            _ when this == UnsupportedMediaType => onUnsupportedMediaType(),
            _ when this == ValidationError => onValidationError(),
            _ => otherwise(Value)
        };

    public void Match(Action onConflict,
        Action onInternalError,
        Action onInvalidProjection,
        Action onNotFound,
        Action onPayloadTooLarge,
        Action onSmilesUnavailable,
        Action onSubstructureNotFound,
        Action onUnsupportedMediaType,
        Action onValidationError,
        Action<string> otherwise)
    {
        if (this == Conflict) onConflict();
        else if (this == InternalError) onInternalError();
        else if (this == InvalidProjection) onInvalidProjection();
        else if (this == NotFound) onNotFound();
        else if (this == PayloadTooLarge) onPayloadTooLarge();
        else if (this == SmilesUnavailable) onSmilesUnavailable();
        else if (this == SubstructureNotFound) onSubstructureNotFound();
        else if (this == UnsupportedMediaType) onUnsupportedMediaType();
        else if (this == ValidationError) onValidationError();
        else otherwise(Value);
    }
}
