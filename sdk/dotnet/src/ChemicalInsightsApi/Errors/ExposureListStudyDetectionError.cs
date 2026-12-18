using System;
using System.Diagnostics.CodeAnalysis;
using System.Threading.Tasks;
using ChemicalInsightsApi.Core.ErrorResponse;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Errors;

public sealed class ExposureListStudyDetectionError : ApiError
{
    private readonly Optional<ProblemDetail> _problemDetailValue;

    private ExposureListStudyDetectionError(Optional<ProblemDetail> problemDetailValue,
        Optional<RawError> fallback) : base(fallback)
    {
        _problemDetailValue = problemDetailValue;
    }

    private static ExposureListStudyDetectionError AsProblemDetail(ProblemDetail value) =>
        new(Optional<ProblemDetail>.Some(value), default);

    private static ExposureListStudyDetectionError AsFallback(RawError value) =>
        new(default, Optional<RawError>.Some(value));

    public bool TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value) =>
        _problemDetailValue.TryGetValue(out value);

    public TResult Match<TResult>(Func<ProblemDetail, TResult> onProblemDetail, Func<RawError, TResult> otherwise) =>
        this switch
        {
            _ when TryGetProblemDetail(out var problemDetailValue) => onProblemDetail(problemDetailValue),
            _ when TryGetRawError(out var fallback) => otherwise(fallback),
            _ => throw new InvalidOperationException($"{nameof(ExposureListStudyDetectionError)} holds no value.")
        };

    public void Match(Action<ProblemDetail> onProblemDetail, Action<RawError> otherwise)
    {
        if (TryGetProblemDetail(out var problemDetailValue)) onProblemDetail(problemDetailValue);
        else if (TryGetRawError(out var fallback)) otherwise(fallback);
        else throw new InvalidOperationException($"{nameof(ExposureListStudyDetectionError)} holds no value.");
    }

    private static Task<ExposureListStudyDetectionError> Create(FailedResponse response) =>
        response.StatusCode switch
        {
            400 or 500 => response.Json<ProblemDetail>().As(AsProblemDetail),
            _ => response.RawBody().As(AsFallback)
        };

    internal static ApiErrorResponse<ExposureListStudyDetectionError> Response { get; } = new(Create);
}
