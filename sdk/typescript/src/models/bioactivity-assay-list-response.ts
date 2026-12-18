import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** mv_bioactivity exploded by assay-list membership (one row per endpoint x list). */
export type BioactivityAssayListResponse = {
  /** Surrogate bigint row key for this materialized view (ROW_NUMBER) */
  id: number;
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** invitrodb assay endpoint id (aeid) */
  aeid?: number | null;
  /** Name of the assay component endpoint (aeid) */
  assayComponentEndpointName?: string | null;
  /** Winning tcplfit2 curve-fit model name (e.g. hill, gnls, cnst) */
  modl?: string | null;
  /** tcpl fit category code describing the curve-fit outcome and shape */
  fitc?: number | null;
  /** Derived fit-category rank (0/1/2) from fitc codes, used to order curve quality */
  fitcOrdr?: number | null;
  /** Activity probability from the mc5 hitcall model (mc5 actp) */
  actp?: number | null;
  /** tcplfit2 winning-model type/directionality indicator (mc5 model_type) */
  modelType?: number | null;
  /** Efficacy cutoff in response units used to call activity (mc) */
  coff?: number | null;
  /** Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5 */
  hitc?: number | null;
  /** Active call flag: true when continuous hitcall hitc >= 0.9 */
  actc?: boolean | null;
  /** Baseline median absolute deviation, the noise estimate for the endpoint (mc) */
  bmad?: number | null;
  /** Maximum median response observed across tested concentrations (mc) */
  maxMed?: number | null;
  /** Single-conc efficacy cutoff in response units */
  coffSc?: number | null;
  /** Single-conc hitcall (active/inactive) for the sc representative point */
  hitcSc?: number | null;
  /** Baseline median absolute deviation for the single-conc data */
  bmadSc?: number | null;
  /** Maximum median response in the single-conc data */
  maxMedSc?: number | null;
  /** Single-conc test concentration for the sc representative point (uM) */
  concSc?: number | null;
  /** tcplfit2 scale parameter a; response-scale term whose meaning depends on the winning model */
  a?: number | null;
  /** Concentration at 10 percent of maximal response (uM) */
  ac10?: number | null;
  /** Concentration at 1 baseline SD (bmad) above baseline (uM) */
  ac1Sd?: number | null;
  /** Concentration at 20 percent of maximal response (uM) */
  ac20?: number | null;
  /** Concentration at 5 percent of maximal response (uM) */
  ac5?: number | null;
  /** Half-maximal activity concentration, AC50 (uM) */
  ac50?: number | null;
  /** Loss-side half-maximal concentration for the gain-loss model (uM) */
  ac50Loss?: number | null;
  /** Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM) */
  acc?: number | null;
  /** tcplfit2 concentration-scale parameter b; meaning depends on the winning model */
  b?: number | null;
  /** Benchmark dose concentration producing the benchmark response BMR (uM) */
  bmd?: number | null;
  /** Lower confidence bound on the benchmark dose (uM) */
  bmdl?: number | null;
  /** Upper confidence bound on the benchmark dose (uM) */
  bmdu?: number | null;
  /** Benchmark response level used to derive the BMD (response units) */
  bmr?: number | null;
  /** Akaike weight of the constant model vs winning model (continuous hitcall component) */
  caikwt?: number | null;
  /** Fitted error term: scale of the Student-t error distribution (log scale) */
  er?: number | null;
  /** Gain AC50 parameter: concentration at half-maximal gain response (uM) */
  ga?: number | null;
  /** Continuous hitcall (0-1 active probability) from mc5_param; >=0.9 treated as active */
  hitcall?: number | null;
  /** Loss AC50 parameter for the gain-loss (gnls) model (concentration, uM) */
  la?: number | null;
  /** Lowest observed effect concentration (uM) */
  loec?: number | null;
  /** Maximum log-likelihood of the winning model fit */
  mll?: number | null;
  /** Gain power / slope (Hill coefficient) parameter of the winning model */
  p?: number | null;
  /** Loss power / slope parameter for the gain-loss (gnls) model */
  q?: number | null;
  /** Root mean square error of the winning model fit */
  rmse?: number | null;
  /** Modeled top: maximal response of the winning curve in response units */
  top?: number | null;
  /** Ratio of modeled top to the efficacy cutoff (dimensionless efficacy) */
  topOverCutoff?: number | null;
  /** Top parameter (tp): theoretical maximal modeled response of the winning curve */
  tp?: number | null;
  /** Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless) */
  scaledTop?: number | null;
  /** invitrodb mc6 flag method ids raised on the fit (comma-separated list) */
  flag?: string | null;
  /** Count of mc6 fit flags raised for the mc series */
  nflg?: number | null;
  /** High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36 */
  highConfActive?: boolean | null;
  /** True when this row is the representative mc sample for the aeid/substance */
  representativeSample?: boolean | null;
  /** Cytotoxicity burst median concentration (uM) */
  cytotoxMedianUm?: number | null;
  /** Lower bound of the cytotoxicity burst concentration (uM) */
  cytotoxLowerBoundUm?: number | null;
  /** AED from AC50 via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) */
  aedAc50Sumcl50?: number | null;
  /** AED from AC50 via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) */
  aedAc50Sumcl95?: number | null;
  /** AED from ACC via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) */
  aedAccSumcl50?: number | null;
  /** AED from ACC via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) */
  aedAccSumcl95?: number | null;
  /** AED from BMD via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) */
  aedBmdSumcl50?: number | null;
  /** AED from BMD via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) */
  aedBmdSumcl95?: number | null;
  /** Units of the AED values (mg/kg/day) */
  aedValUnit?: string | null;
  /** HTTK toxicokinetic model used to derive Css and AEDs */
  httkModel?: string | null;
  /** invitrodb release version of the source bioactivity data (e.g. 4.3) */
  invitrodbVersion?: string | null;
  /** R httk package version used for the AED calculations */
  httkVersion?: string | null;
  /** AED of the cytotox lower-bound burst using 50th-percentile Css (mg/kg/day) */
  cytotoxLowerCss50?: number | null;
  /** AED of the cytotox median burst using 50th-percentile Css (mg/kg/day) */
  cytotoxMedianCss50?: number | null;
  /** AED of the cytotox lower-bound burst using 95th-percentile Css (mg/kg/day) */
  cytotoxLowerCss95?: number | null;
  /** AED of the cytotox median burst using 95th-percentile Css (mg/kg/day) */
  cytotoxMedianCss95?: number | null;
  /** Human-readable assay name */
  assayName?: string | null;
  /** Assay description text */
  assayDesc?: string | null;
  /** Assay readout timepoint in hours */
  timepointHr?: number | null;
  /** Source organism of the assay biological system */
  organism?: string | null;
  /** Tissue of origin for the assay system */
  tissue?: string | null;
  /** Cell format of the assay (e.g. cell line, primary cells, cell-free) */
  cellFormat?: string | null;
  /** Short name of the cell line or cell type used */
  cellShortName?: string | null;
  /** Assay source or vendor name (e.g. ATG, NVS, BSK) */
  assaySourceName?: string | null;
  /** Intended target family of the assay (e.g. nuclear receptor) */
  intendedTargetFamily?: string | null;
  /** Assay collections (lists) containing this endpoint (semicolon list) */
  assayListNames?: string | null;
  /** Official gene symbols for the assay targets (semicolon list) */
  officialSymbolCollapsed?: string | null;
  /** Raw median cytotoxicity concentration before global-MAD adjustment (uM) */
  cytotoxMedianRaw?: number | null;
  /** Median absolute deviation of the cytotoxicity concentrations (log10 scale) */
  cytotoxMad?: number | null;
  /** Global median absolute deviation floor applied to the cytotox estimate */
  globalMad?: number | null;
  /** Log10 of the median cytotoxicity burst concentration */
  cytotoxMedianLog?: number | null;
  /** Number of cytotoxicity/burst assays tested for the chemical */
  cytotoxNtested?: number | null;
  /** Number of cytotoxicity/burst assays called active for the chemical */
  cytotoxNhit?: number | null;
  /** Log10 of the lower-bound cytotoxicity burst concentration */
  cytotoxLowerBoundLog?: number | null;
  /** invitrodb internal chemical id (chid) */
  chid?: number | null;
  /** invitrodb sample id (spid) for the tested chemical sample */
  spid?: string | null;
  /** invitrodb level-5 series id (m5id) for the multi-conc hitcall record */
  m5Id?: number | null;
  /** invitrodb level-4 series id (m4id) for the multi-conc concentration-response series */
  m4Id?: number | null;
  /** invitrodb single-conc level-2 (hitcall) series id (s2id) */
  s2Id?: number | null;
  /** invitrodb single-conc level-1 (normalized) series id (s1id) */
  s1Id?: number | null;
  /** invitrodb assay list (collection) id */
  assayListId?: number | null;
  /** Assay collection (list) name */
  assayListName?: string | null;
  /** Number of assay endpoints defined in the collection */
  nAssayEndpointsInList?: number | null;
  /** Date the source data were exported from invitrodb/HTTK */
  exportDate: Date;
  /** Version tag of the served data snapshot */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityAssayListResponseSchema: Schema<BioactivityAssayListResponse> =
  s.object<BioactivityAssayListResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      aeid: s.optionalNullable(s.int()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      modl: s.optionalNullable(s.string()),
      fitc: s.optionalNullable(s.int()),
      fitcOrdr: s.optionalNullable(s.int()),
      actp: s.optionalNullable(s.float64()),
      modelType: s.optionalNullable(s.int()),
      coff: s.optionalNullable(s.float64()),
      hitc: s.optionalNullable(s.float64()),
      actc: s.optionalNullable(s.boolean()),
      bmad: s.optionalNullable(s.float64()),
      maxMed: s.optionalNullable(s.float64()),
      coffSc: s.optionalNullable(s.float64()),
      hitcSc: s.optionalNullable(s.float64()),
      bmadSc: s.optionalNullable(s.float64()),
      maxMedSc: s.optionalNullable(s.float64()),
      concSc: s.optionalNullable(s.float64()),
      a: s.optionalNullable(s.float64()),
      ac10: s.optionalNullable(s.float64()),
      ac1Sd: s.optionalNullable(s.float64()),
      ac20: s.optionalNullable(s.float64()),
      ac5: s.optionalNullable(s.float64()),
      ac50: s.optionalNullable(s.float64()),
      ac50Loss: s.optionalNullable(s.float64()),
      acc: s.optionalNullable(s.float64()),
      b: s.optionalNullable(s.float64()),
      bmd: s.optionalNullable(s.float64()),
      bmdl: s.optionalNullable(s.float64()),
      bmdu: s.optionalNullable(s.float64()),
      bmr: s.optionalNullable(s.float64()),
      caikwt: s.optionalNullable(s.float64()),
      er: s.optionalNullable(s.float64()),
      ga: s.optionalNullable(s.float64()),
      hitcall: s.optionalNullable(s.float64()),
      la: s.optionalNullable(s.float64()),
      loec: s.optionalNullable(s.float64()),
      mll: s.optionalNullable(s.float64()),
      p: s.optionalNullable(s.float64()),
      q: s.optionalNullable(s.float64()),
      rmse: s.optionalNullable(s.float64()),
      top: s.optionalNullable(s.float64()),
      topOverCutoff: s.optionalNullable(s.float64()),
      tp: s.optionalNullable(s.float64()),
      scaledTop: s.optionalNullable(s.float64()),
      flag: s.optionalNullable(s.string()),
      nflg: s.optionalNullable(s.int()),
      highConfActive: s.optionalNullable(s.boolean()),
      representativeSample: s.optionalNullable(s.boolean()),
      cytotoxMedianUm: s.optionalNullable(s.float64()),
      cytotoxLowerBoundUm: s.optionalNullable(s.float64()),
      aedAc50Sumcl50: s.optionalNullable(s.float64()),
      aedAc50Sumcl95: s.optionalNullable(s.float64()),
      aedAccSumcl50: s.optionalNullable(s.float64()),
      aedAccSumcl95: s.optionalNullable(s.float64()),
      aedBmdSumcl50: s.optionalNullable(s.float64()),
      aedBmdSumcl95: s.optionalNullable(s.float64()),
      aedValUnit: s.optionalNullable(s.string()),
      httkModel: s.optionalNullable(s.string()),
      invitrodbVersion: s.optionalNullable(s.string()),
      httkVersion: s.optionalNullable(s.string()),
      cytotoxLowerCss50: s.optionalNullable(s.float64()),
      cytotoxMedianCss50: s.optionalNullable(s.float64()),
      cytotoxLowerCss95: s.optionalNullable(s.float64()),
      cytotoxMedianCss95: s.optionalNullable(s.float64()),
      assayName: s.optionalNullable(s.string()),
      assayDesc: s.optionalNullable(s.string()),
      timepointHr: s.optionalNullable(s.float64()),
      organism: s.optionalNullable(s.string()),
      tissue: s.optionalNullable(s.string()),
      cellFormat: s.optionalNullable(s.string()),
      cellShortName: s.optionalNullable(s.string()),
      assaySourceName: s.optionalNullable(s.string()),
      intendedTargetFamily: s.optionalNullable(s.string()),
      assayListNames: s.optionalNullable(s.string()),
      officialSymbolCollapsed: s.optionalNullable(s.string()),
      cytotoxMedianRaw: s.optionalNullable(s.float64()),
      cytotoxMad: s.optionalNullable(s.float64()),
      globalMad: s.optionalNullable(s.float64()),
      cytotoxMedianLog: s.optionalNullable(s.float64()),
      cytotoxNtested: s.optionalNullable(s.float64()),
      cytotoxNhit: s.optionalNullable(s.float64()),
      cytotoxLowerBoundLog: s.optionalNullable(s.float64()),
      chid: s.optionalNullable(s.int()),
      spid: s.optionalNullable(s.string()),
      m5Id: s.optionalNullable(s.int()),
      m4Id: s.optionalNullable(s.int()),
      s2Id: s.optionalNullable(s.int()),
      s1Id: s.optionalNullable(s.int()),
      assayListId: s.optionalNullable(s.int()),
      assayListName: s.optionalNullable(s.string()),
      nAssayEndpointsInList: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      _keysMap: {
        ac1Sd: "ac1sd",
        m5Id: "m5id",
        m4Id: "m4id",
        s2Id: "s2id",
        s1Id: "s1id",
      },
    },
    { additionalProperties: s.json() },
  );
