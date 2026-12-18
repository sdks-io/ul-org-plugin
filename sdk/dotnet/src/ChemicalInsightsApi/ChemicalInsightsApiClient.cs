using System.Net.Http;
using ChemicalInsightsApi.Api;
using ChemicalInsightsApi.Core;
using ChemicalInsightsApi.Core.Configuration;
using ChemicalInsightsApi.Core.Logging;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi;

/// <summary>
/// The CI API provides programmatic access to public chemical, hazard and exposure data through a set of endpoints.
/// <para>
/// <b>Terms of use:</b> The API is provided as-is, without warranty. Data may change between data versions; check <c>dataVersion</c> and <c>exportDate</c> on each record. Please keep request rates reasonable and cite Chemical Insights when using the data.
/// </para>
/// </summary>
public sealed class ChemicalInsightsApiClient
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    public ChemicalInsightsApiClient(HttpClient httpClient, ChemicalInsightsApiClientOptions options)
    {
        _server = new Server(options.Environment, options.Server);
        var queryParameterFactory = new QueryParameterFactory([]);
        var templateParamsFactory = new TemplateParamsFactory([]);
        var urlFactory = new UriFactory(queryParameterFactory, templateParamsFactory);
        var headersFactory = new HeadersFactory([
            new HeaderParam("User-Agent", "ChemicalInsightsApiClient/1.0.0 CSharp"),
            new HeaderParam("X-APIMatic-Lang", "CSharp"),
            new HeaderParam("X-APIMatic-Package-Version", "1.0.0"),
            new HeaderParam("X-APIMatic-Gen-Version", "4.0.0"),
            new HeaderParam("X-APIMatic-OS", RuntimeEnvironment.Os),
            new HeaderParam("X-APIMatic-Runtime", RuntimeEnvironment.Runtime),
        ]);
        var retryPolicy = new RetryPolicy(options.Retry, options.TimeProvider);
        var sendTimeout = SendTimeout.Create(options.Timeout, options.TimeProvider);
        var httpLogger = new HttpLogger(
            options.Logging.WithEnvironmentDefaults("CHEMICAL_INSIGHTS_API_LOG"),
            "ChemicalInsightsApiClient",
            options.TimeProvider);
        var responseContexts = new ResponseContextFactory(options.TimeProvider, options.StreamReadTimeout);
        _rawClient =
            new RawClient(
                httpClient,
                urlFactory,
                headersFactory,
                retryPolicy,
                sendTimeout,
                httpLogger,
                options.Hooks,
                responseContexts);
        _auth = new AuthSchemes(options);
    }

    /// <summary>
    /// Chemical collections catalog and collection-to-chemical lookups.
    /// </summary>
    public ChemicalCollections ChemicalCollections => field ??= new ChemicalCollections(_rawClient, _server, _auth);

    /// <summary>
    /// Chemical details lookup by identifier.
    /// </summary>
    public ChemicalDetails ChemicalDetails => field ??= new ChemicalDetails(_rawClient, _server, _auth);

    /// <summary>
    /// Chemical identifier lookup operations.
    /// </summary>
    public ChemicalIdentifiers ChemicalIdentifiers => field ??= new ChemicalIdentifiers(_rawClient, _server, _auth);

    /// <summary>
    /// Chemical structure image rendering from SMILES.
    /// </summary>
    public ChemicalImage ChemicalImage => field ??= new ChemicalImage(_rawClient, _server);

    /// <summary>
    /// Chemical property records for a chemical.
    /// </summary>
    public ChemicalProperties ChemicalProperties => field ??= new ChemicalProperties(_rawClient, _server, _auth);

    /// <summary>
    /// Reference lists such as QC levels and identifier types.
    /// </summary>
    public ChemicalReferenceData ChemicalReferenceData =>
        field ??= new ChemicalReferenceData(_rawClient, _server, _auth);

    /// <summary>
    /// Chemical search by name, identifier or modified search value.
    /// </summary>
    public ChemicalSearch ChemicalSearch => field ??= new ChemicalSearch(_rawClient, _server, _auth);

    /// <summary>
    /// EPA CDR consumer and commercial use data and summaries.
    /// </summary>
    public ExposureCdrConsumer ExposureCdrConsumer => field ??= new ExposureCdrConsumer(_rawClient, _server, _auth);

    /// <summary>
    /// EPA CDR industrial use data and summaries.
    /// </summary>
    public ExposureCdrIndustrial ExposureCdrIndustrial =>
        field ??= new ExposureCdrIndustrial(_rawClient, _server, _auth);

    /// <summary>
    /// Exposure card snapshot and cache refresh status.
    /// </summary>
    public ExposureCache ExposureCache => field ??= new ExposureCache(_rawClient, _server, _auth);

    /// <summary>
    /// Emission, predicted emission and production use data.
    /// </summary>
    public ExposureEmission ExposureEmission => field ??= new ExposureEmission(_rawClient, _server, _auth);

    /// <summary>
    /// Collected and predicted functional use data.
    /// </summary>
    public ExposureFunctionalUse ExposureFunctionalUse =>
        field ??= new ExposureFunctionalUse(_rawClient, _server, _auth);

    /// <summary>
    /// High-throughput toxicokinetics (HTTK) data.
    /// </summary>
    public ExposureHttk ExposureHttk => field ??= new ExposureHttk(_rawClient, _server, _auth);

    /// <summary>
    /// In vitro to in vivo extrapolation (IVIVE) chemicals and results.
    /// </summary>
    public ExposureIvive ExposureIvive => field ??= new ExposureIvive(_rawClient, _server, _auth);

    /// <summary>
    /// IVIVE in vivo data.
    /// </summary>
    public ExposureIviveInVivo ExposureIviveInVivo => field ??= new ExposureIviveInVivo(_rawClient, _server, _auth);

    /// <summary>
    /// In vitro toxicokinetics data.
    /// </summary>
    public ExposureInVitroTk ExposureInVitroTk => field ??= new ExposureInVitroTk(_rawClient, _server, _auth);

    /// <summary>
    /// Intake data: exposure pathways, biomonitoring-inferred exposures, SEEM predictions and summaries.
    /// </summary>
    public ExposureIntake ExposureIntake => field ??= new ExposureIntake(_rawClient, _server, _auth);

    /// <summary>
    /// List presence data for chemicals.
    /// </summary>
    public ExposureListPresence ExposureListPresence => field ??= new ExposureListPresence(_rawClient, _server, _auth);

    /// <summary>
    /// Environmental media samples, sample summaries and study detections.
    /// </summary>
    public ExposureMedia ExposureMedia => field ??= new ExposureMedia(_rawClient, _server, _auth);

    /// <summary>
    /// Product categories and product composition.
    /// </summary>
    public ExposureProducts ExposureProducts => field ??= new ExposureProducts(_rawClient, _server, _auth);

    /// <summary>
    /// Toxicokinetics executive summary of data availability across tables.
    /// </summary>
    public ExposureTkSummary ExposureTkSummary => field ??= new ExposureTkSummary(_rawClient, _server, _auth);

    /// <summary>
    /// Definitions for function categories, list presence keywords and product use categories (PUC).
    /// </summary>
    public ExposureUseDefinitions ExposureUseDefinitions =>
        field ??= new ExposureUseDefinitions(_rawClient, _server, _auth);

    /// <summary>
    /// Use data summaries.
    /// </summary>
    public ExposureUseSummary ExposureUseSummary => field ??= new ExposureUseSummary(_rawClient, _server, _auth);

    /// <summary>
    /// Targeted assay annotations and assay lists.
    /// </summary>
    public HazardAssayAnnotation HazardAssayAnnotation =>
        field ??= new HazardAssayAnnotation(_rawClient, _server, _auth);

    /// <summary>
    /// Targeted assay bioactivity, summaries and minimum bioactivity.
    /// </summary>
    public HazardAssayBioactivity HazardAssayBioactivity =>
        field ??= new HazardAssayBioactivity(_rawClient, _server, _auth);

    /// <summary>
    /// Targeted assay multi-concentration (MC) data, summaries and representative samples.
    /// </summary>
    public HazardAssayMc HazardAssayMc => field ??= new HazardAssayMc(_rawClient, _server, _auth);

    /// <summary>
    /// Targeted assay single-concentration (SC) data, summaries and representative samples.
    /// </summary>
    public HazardAssaySc HazardAssaySc => field ??= new HazardAssaySc(_rawClient, _server, _auth);

    /// <summary>
    /// Hazard assessments, including carcinogenic classification.
    /// </summary>
    public HazardAssessments HazardAssessments => field ??= new HazardAssessments(_rawClient, _server, _auth);

    /// <summary>
    /// High-throughput phenotypic profiling (HTPP) category, feature and POD summaries.
    /// </summary>
    public HazardHtpp HazardHtpp => field ??= new HazardHtpp(_rawClient, _server, _auth);

    /// <summary>
    /// High-throughput transcriptomics (HTTR) POD and signature summaries.
    /// </summary>
    public HazardHttr HazardHttr => field ??= new HazardHttr(_rawClient, _server, _auth);

    /// <summary>
    /// In vivo study summaries.
    /// </summary>
    public HazardInVivo HazardInVivo => field ??= new HazardInVivo(_rawClient, _server, _auth);

    /// <summary>
    /// Executive summary of hazard model data availability.
    /// </summary>
    public HazardModelsSummary HazardModelsSummary => field ??= new HazardModelsSummary(_rawClient, _server, _auth);

    /// <summary>
    /// OPERA CatMOS and CERAPP/CoMPARA model endpoint predictions.
    /// </summary>
    public HazardOpera HazardOpera => field ??= new HazardOpera(_rawClient, _server, _auth);

    /// <summary>
    /// Skin sensitization data.
    /// </summary>
    public HazardSkinSensitization HazardSkinSensitization =>
        field ??= new HazardSkinSensitization(_rawClient, _server, _auth);

    /// <summary>
    /// ToxCast androgen receptor (AR) and estrogen receptor (ER) pathway models.
    /// </summary>
    public HazardToxCast HazardToxCast => field ??= new HazardToxCast(_rawClient, _server, _auth);

    /// <summary>
    /// Request an API key. Approved keys are sent in the x-api-key header; requests are reviewed by an administrator.
    /// </summary>
    public PlatformApiKeys PlatformApiKeys => field ??= new PlatformApiKeys(_rawClient, _server);

    /// <summary>
    /// UI configuration used by the Navigator frontend: grid configuration, link specifications and help content.
    /// </summary>
    public PlatformUiConfig PlatformUiConfig => field ??= new PlatformUiConfig(_rawClient, _server);
}
