import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Compact potency-details navigator view of mv_bioactivity for a single CIChem: curve-fit potency,
 * cytotoxicity, and assay annotation columns.
 */
export type BioactivityNavigatorPotencyDetailsResponse = {
  /** CIChem checksum chemical identifier used to join to CIRI chemical records */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) for the tested chemical */
  dsstoxSubstanceId?: string | null;
  /** invitrodb assay endpoint id (aeid) */
  aeid?: number | null;
  /** Name of the assay component endpoint (aeid) */
  assayComponentEndpointName?: string | null;
  /** Assay collections (lists) containing this endpoint (semicolon list) */
  assayListNames?: string | null;
  /** invitrodb level-4 series id (m4id) for the multi-conc concentration-response series */
  m4Id?: number | null;
  /** Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5 */
  hitc?: number | null;
  /** Efficacy cutoff in response units used to call activity (mc) */
  coff?: number | null;
  /** Maximum median response observed across tested concentrations (mc) */
  maxMed?: number | null;
  /** Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless) */
  scaledTop?: number | null;
  /** Half-maximal activity concentration, AC50 (uM) */
  ac50?: number | null;
  /** Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM) */
  acc?: number | null;
  /** Benchmark dose concentration producing the benchmark response BMR (uM) */
  bmd?: number | null;
  /** Benchmark response level used to derive the BMD (response units) */
  bmr?: number | null;
  /** invitrodb single-conc level-2 (hitcall) series id (s2id) */
  s2Id?: number | null;
  /** Single-conc hitcall (active/inactive) for the sc representative point */
  hitcSc?: number | null;
  /** Single-conc efficacy cutoff in response units */
  coffSc?: number | null;
  /** Maximum median response in the single-conc data */
  maxMedSc?: number | null;
  /** Single-conc test concentration for the sc representative point (uM) */
  concSc?: number | null;
  /** invitrodb mc6 flag method ids raised on the fit (comma-separated list) */
  flag?: string | null;
  /** Count of mc6 fit flags raised for the mc series */
  nflg?: number | null;
  /** tcpl fit category code describing the curve-fit outcome and shape */
  fitc?: number | null;
  /** True when this row is the representative mc sample for the aeid/substance */
  representativeSample?: boolean | null;
  /** High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36 */
  highConfActive?: boolean | null;
  /** Cytotoxicity burst median concentration (uM) */
  cytotoxMedianUm?: number | null;
  /** Lower bound of the cytotoxicity burst concentration (uM) */
  cytotoxLowerBoundUm?: number | null;
  /** Source organism of the assay biological system */
  organism?: string | null;
  /** Tissue of origin for the assay system */
  tissue?: string | null;
  /** Cell format of the assay (e.g. cell line, primary cells, cell-free) */
  cellFormat?: string | null;
  /** Short name of the cell line or cell type used */
  cellShortName?: string | null;
  /** Intended target family of the assay (e.g. nuclear receptor) */
  intendedTargetFamily?: string | null;
  /** Official gene symbols for the assay targets (semicolon list) */
  officialSymbolCollapsed?: string | null;
  /** Date the source data were exported from invitrodb/HTTK */
  exportDate: Date;
  /** Version tag of the served data snapshot */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const bioactivityNavigatorPotencyDetailsResponseSchema: Schema<BioactivityNavigatorPotencyDetailsResponse> =
  s.object<BioactivityNavigatorPotencyDetailsResponse>(
    {
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      aeid: s.optionalNullable(s.int()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      assayListNames: s.optionalNullable(s.string()),
      m4Id: s.optionalNullable(s.int()),
      hitc: s.optionalNullable(s.float64()),
      coff: s.optionalNullable(s.float64()),
      maxMed: s.optionalNullable(s.float64()),
      scaledTop: s.optionalNullable(s.float64()),
      ac50: s.optionalNullable(s.float64()),
      acc: s.optionalNullable(s.float64()),
      bmd: s.optionalNullable(s.float64()),
      bmr: s.optionalNullable(s.float64()),
      s2Id: s.optionalNullable(s.int()),
      hitcSc: s.optionalNullable(s.float64()),
      coffSc: s.optionalNullable(s.float64()),
      maxMedSc: s.optionalNullable(s.float64()),
      concSc: s.optionalNullable(s.float64()),
      flag: s.optionalNullable(s.string()),
      nflg: s.optionalNullable(s.int()),
      fitc: s.optionalNullable(s.int()),
      representativeSample: s.optionalNullable(s.boolean()),
      highConfActive: s.optionalNullable(s.boolean()),
      cytotoxMedianUm: s.optionalNullable(s.float64()),
      cytotoxLowerBoundUm: s.optionalNullable(s.float64()),
      organism: s.optionalNullable(s.string()),
      tissue: s.optionalNullable(s.string()),
      cellFormat: s.optionalNullable(s.string()),
      cellShortName: s.optionalNullable(s.string()),
      intendedTargetFamily: s.optionalNullable(s.string()),
      officialSymbolCollapsed: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      _keysMap: {
        m4Id: "m4id",
        s2Id: "s2id",
      },
    },
    { additionalProperties: s.json() },
  );
