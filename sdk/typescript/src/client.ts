import { buildAuthSchemes, type AuthSchemes } from "./auth-schemes.js";
import type { ClientOptions } from "./client-options.js";
import { buildCoreClientOptions } from "./core/client-options.js";
import { RawClient } from "./core/raw-client.js";
import * as host from "./core/runtime-environment.js";
import * as s from "./core/validation/index.js";
import { ChemicalCollections } from "./resources/chemical-collections.js";
import { ChemicalDetails } from "./resources/chemical-details.js";
import { ChemicalIdentifiers } from "./resources/chemical-identifiers.js";
import { ChemicalImage } from "./resources/chemical-image.js";
import { ChemicalProperties } from "./resources/chemical-properties.js";
import { ChemicalReferenceData } from "./resources/chemical-reference-data.js";
import { ChemicalSearch } from "./resources/chemical-search.js";
import { ExposureCache } from "./resources/exposure-cache.js";
import { ExposureCdrConsumer } from "./resources/exposure-cdr-consumer.js";
import { ExposureCdrIndustrial } from "./resources/exposure-cdr-industrial.js";
import { ExposureEmission } from "./resources/exposure-emission.js";
import { ExposureFunctionalUse } from "./resources/exposure-functional-use.js";
import { ExposureHttk } from "./resources/exposure-httk.js";
import { ExposureInVitroTk } from "./resources/exposure-in-vitro-tk.js";
import { ExposureIntake } from "./resources/exposure-intake.js";
import { ExposureIviveInVivo } from "./resources/exposure-ivive-in-vivo.js";
import { ExposureIvive } from "./resources/exposure-ivive.js";
import { ExposureListPresence } from "./resources/exposure-list-presence.js";
import { ExposureMedia } from "./resources/exposure-media.js";
import { ExposureProducts } from "./resources/exposure-products.js";
import { ExposureTkSummary } from "./resources/exposure-tk-summary.js";
import { ExposureUseDefinitions } from "./resources/exposure-use-definitions.js";
import { ExposureUseSummary } from "./resources/exposure-use-summary.js";
import { HazardAssayAnnotation } from "./resources/hazard-assay-annotation.js";
import { HazardAssayBioactivity } from "./resources/hazard-assay-bioactivity.js";
import { HazardAssayMc } from "./resources/hazard-assay-mc.js";
import { HazardAssaySc } from "./resources/hazard-assay-sc.js";
import { HazardAssessments } from "./resources/hazard-assessments.js";
import { HazardHtpp } from "./resources/hazard-htpp.js";
import { HazardHttr } from "./resources/hazard-httr.js";
import { HazardInVivo } from "./resources/hazard-in-vivo.js";
import { HazardModelsSummary } from "./resources/hazard-models-summary.js";
import { HazardOpera } from "./resources/hazard-opera.js";
import { HazardSkinSensitization } from "./resources/hazard-skin-sensitization.js";
import { HazardToxCast } from "./resources/hazard-tox-cast.js";
import { PlatformApiKeys } from "./resources/platform-api-keys.js";
import { PlatformUiConfig } from "./resources/platform-ui-config.js";
import { buildServers, type Servers } from "./servers.js";

/**
 * The CI API provides programmatic access to public chemical, hazard and exposure data through a
 * set of endpoints.
 *
 * **Terms of use:** The API is provided as-is, without warranty. Data may change between data
 * versions; check `dataVersion` and `exportDate` on each record. Please keep request rates
 * reasonable and cite Chemical Insights when using the data.
 */
export class ChemicalInsightsApiClient {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;
  #chemicalSearch?: ChemicalSearch;
  #chemicalDetails?: ChemicalDetails;
  #chemicalIdentifiers?: ChemicalIdentifiers;
  #chemicalReferenceData?: ChemicalReferenceData;
  #chemicalProperties?: ChemicalProperties;
  #chemicalImage?: ChemicalImage;
  #chemicalCollections?: ChemicalCollections;
  #hazardAssessments?: HazardAssessments;
  #hazardInVivo?: HazardInVivo;
  #hazardOpera?: HazardOpera;
  #hazardModelsSummary?: HazardModelsSummary;
  #hazardToxCast?: HazardToxCast;
  #hazardHtpp?: HazardHtpp;
  #hazardHttr?: HazardHttr;
  #hazardSkinSensitization?: HazardSkinSensitization;
  #hazardAssayAnnotation?: HazardAssayAnnotation;
  #hazardAssayBioactivity?: HazardAssayBioactivity;
  #hazardAssayMc?: HazardAssayMc;
  #hazardAssaySc?: HazardAssaySc;
  #exposureCache?: ExposureCache;
  #exposureEmission?: ExposureEmission;
  #exposureIntake?: ExposureIntake;
  #exposureIvive?: ExposureIvive;
  #exposureHttk?: ExposureHttk;
  #exposureInVitroTk?: ExposureInVitroTk;
  #exposureIviveInVivo?: ExposureIviveInVivo;
  #exposureTkSummary?: ExposureTkSummary;
  #exposureMedia?: ExposureMedia;
  #exposureCdrConsumer?: ExposureCdrConsumer;
  #exposureCdrIndustrial?: ExposureCdrIndustrial;
  #exposureUseDefinitions?: ExposureUseDefinitions;
  #exposureFunctionalUse?: ExposureFunctionalUse;
  #exposureListPresence?: ExposureListPresence;
  #exposureProducts?: ExposureProducts;
  #exposureUseSummary?: ExposureUseSummary;
  #platformUiConfig?: PlatformUiConfig;
  #platformApiKeys?: PlatformApiKeys;

  constructor(options: ClientOptions = {}) {
    this.#rawClient = new RawClient({
      ...buildCoreClientOptions(options, "CHEMICAL_INSIGHTS_API_LOG"),
      defaultHeaders: [
        { name: "User-Agent", value: "ChemicalInsightsApiClient/1.0.0 TypeScript", schema: s.string() },
        { name: "X-APIMatic-Lang", value: "TypeScript", schema: s.string() },
        { name: "X-APIMatic-Package-Version", value: "1.0.0", schema: s.string() },
        { name: "X-APIMatic-Gen-Version", value: "4.0.0", schema: s.string() },
        { name: "X-APIMatic-OS", value: host.operatingSystem(), schema: s.optional(s.string()) },
        { name: "X-APIMatic-Runtime", value: host.runtimeDescription(), schema: s.optional(s.string()) },
      ],
      defaultQuery: [],
      defaultPathParams: [],
    });

    this.#servers = buildServers(options);

    this.#auth = buildAuthSchemes(options);
  }

  /**
   * Chemical search by name, identifier or modified search value.
   */
  get chemicalSearch(): ChemicalSearch {
    return (this.#chemicalSearch ??= new ChemicalSearch(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Chemical details lookup by identifier.
   */
  get chemicalDetails(): ChemicalDetails {
    return (this.#chemicalDetails ??= new ChemicalDetails(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Chemical identifier lookup operations.
   */
  get chemicalIdentifiers(): ChemicalIdentifiers {
    return (this.#chemicalIdentifiers ??= new ChemicalIdentifiers(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Reference lists such as QC levels and identifier types.
   */
  get chemicalReferenceData(): ChemicalReferenceData {
    return (this.#chemicalReferenceData ??= new ChemicalReferenceData(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Chemical property records for a chemical.
   */
  get chemicalProperties(): ChemicalProperties {
    return (this.#chemicalProperties ??= new ChemicalProperties(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Chemical structure image rendering from SMILES.
   */
  get chemicalImage(): ChemicalImage {
    return (this.#chemicalImage ??= new ChemicalImage(this.#rawClient, this.#servers));
  }

  /**
   * Chemical collections catalog and collection-to-chemical lookups.
   */
  get chemicalCollections(): ChemicalCollections {
    return (this.#chemicalCollections ??= new ChemicalCollections(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Hazard assessments, including carcinogenic classification.
   */
  get hazardAssessments(): HazardAssessments {
    return (this.#hazardAssessments ??= new HazardAssessments(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * In vivo study summaries.
   */
  get hazardInVivo(): HazardInVivo {
    return (this.#hazardInVivo ??= new HazardInVivo(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * OPERA CatMOS and CERAPP/CoMPARA model endpoint predictions.
   */
  get hazardOpera(): HazardOpera {
    return (this.#hazardOpera ??= new HazardOpera(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Executive summary of hazard model data availability.
   */
  get hazardModelsSummary(): HazardModelsSummary {
    return (this.#hazardModelsSummary ??= new HazardModelsSummary(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * ToxCast androgen receptor (AR) and estrogen receptor (ER) pathway models.
   */
  get hazardToxCast(): HazardToxCast {
    return (this.#hazardToxCast ??= new HazardToxCast(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * High-throughput phenotypic profiling (HTPP) category, feature and POD summaries.
   */
  get hazardHtpp(): HazardHtpp {
    return (this.#hazardHtpp ??= new HazardHtpp(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * High-throughput transcriptomics (HTTR) POD and signature summaries.
   */
  get hazardHttr(): HazardHttr {
    return (this.#hazardHttr ??= new HazardHttr(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Skin sensitization data.
   */
  get hazardSkinSensitization(): HazardSkinSensitization {
    return (this.#hazardSkinSensitization ??= new HazardSkinSensitization(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Targeted assay annotations and assay lists.
   */
  get hazardAssayAnnotation(): HazardAssayAnnotation {
    return (this.#hazardAssayAnnotation ??= new HazardAssayAnnotation(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Targeted assay bioactivity, summaries and minimum bioactivity.
   */
  get hazardAssayBioactivity(): HazardAssayBioactivity {
    return (this.#hazardAssayBioactivity ??= new HazardAssayBioactivity(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Targeted assay multi-concentration (MC) data, summaries and representative samples.
   */
  get hazardAssayMc(): HazardAssayMc {
    return (this.#hazardAssayMc ??= new HazardAssayMc(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Targeted assay single-concentration (SC) data, summaries and representative samples.
   */
  get hazardAssaySc(): HazardAssaySc {
    return (this.#hazardAssaySc ??= new HazardAssaySc(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Exposure card snapshot and cache refresh status.
   */
  get exposureCache(): ExposureCache {
    return (this.#exposureCache ??= new ExposureCache(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Emission, predicted emission and production use data.
   */
  get exposureEmission(): ExposureEmission {
    return (this.#exposureEmission ??= new ExposureEmission(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Intake data: exposure pathways, biomonitoring-inferred exposures, SEEM predictions and
   * summaries.
   */
  get exposureIntake(): ExposureIntake {
    return (this.#exposureIntake ??= new ExposureIntake(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * In vitro to in vivo extrapolation (IVIVE) chemicals and results.
   */
  get exposureIvive(): ExposureIvive {
    return (this.#exposureIvive ??= new ExposureIvive(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * High-throughput toxicokinetics (HTTK) data.
   */
  get exposureHttk(): ExposureHttk {
    return (this.#exposureHttk ??= new ExposureHttk(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * In vitro toxicokinetics data.
   */
  get exposureInVitroTk(): ExposureInVitroTk {
    return (this.#exposureInVitroTk ??= new ExposureInVitroTk(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * IVIVE in vivo data.
   */
  get exposureIviveInVivo(): ExposureIviveInVivo {
    return (this.#exposureIviveInVivo ??= new ExposureIviveInVivo(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Toxicokinetics executive summary of data availability across tables.
   */
  get exposureTkSummary(): ExposureTkSummary {
    return (this.#exposureTkSummary ??= new ExposureTkSummary(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Environmental media samples, sample summaries and study detections.
   */
  get exposureMedia(): ExposureMedia {
    return (this.#exposureMedia ??= new ExposureMedia(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * EPA CDR consumer and commercial use data and summaries.
   */
  get exposureCdrConsumer(): ExposureCdrConsumer {
    return (this.#exposureCdrConsumer ??= new ExposureCdrConsumer(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * EPA CDR industrial use data and summaries.
   */
  get exposureCdrIndustrial(): ExposureCdrIndustrial {
    return (this.#exposureCdrIndustrial ??= new ExposureCdrIndustrial(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Definitions for function categories, list presence keywords and product use categories (PUC).
   */
  get exposureUseDefinitions(): ExposureUseDefinitions {
    return (this.#exposureUseDefinitions ??= new ExposureUseDefinitions(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Collected and predicted functional use data.
   */
  get exposureFunctionalUse(): ExposureFunctionalUse {
    return (this.#exposureFunctionalUse ??= new ExposureFunctionalUse(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * List presence data for chemicals.
   */
  get exposureListPresence(): ExposureListPresence {
    return (this.#exposureListPresence ??= new ExposureListPresence(
      this.#rawClient,
      this.#servers,
      this.#auth,
    ));
  }

  /**
   * Product categories and product composition.
   */
  get exposureProducts(): ExposureProducts {
    return (this.#exposureProducts ??= new ExposureProducts(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * Use data summaries.
   */
  get exposureUseSummary(): ExposureUseSummary {
    return (this.#exposureUseSummary ??= new ExposureUseSummary(this.#rawClient, this.#servers, this.#auth));
  }

  /**
   * UI configuration used by the Navigator frontend: grid configuration, link specifications and
   * help content.
   */
  get platformUiConfig(): PlatformUiConfig {
    return (this.#platformUiConfig ??= new PlatformUiConfig(this.#rawClient, this.#servers));
  }

  /**
   * Request an API key. Approved keys are sent in the x-api-key header; requests are reviewed by an
   * administrator.
   */
  get platformApiKeys(): PlatformApiKeys {
    return (this.#platformApiKeys ??= new PlatformApiKeys(this.#rawClient, this.#servers));
  }
}
