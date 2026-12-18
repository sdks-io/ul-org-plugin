import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Cipher projection of ToxCast AR pathway model, combining agonist and antagonist rows (via UNION)
 * into a unified mode/auc shape for UI presentation
 */
export type ToxcastArPathwayModelNavigatorResponse = {
  /** Type of model used */
  modelType?: string | null;
  /** Model name or identifier */
  model?: string | null;
  /** Biological endpoint measured */
  endpoint?: string | null;
  /** Mode of activity: agonist_mode or antagonist_mode depending on the source row */
  mode?: string | null;
  /** Area under the curve for the given mode (agonist or antagonist) */
  auc?: number | null;
  /** Minimum bound of the 95% confidence interval for AUC */
  aucMin95Ci?: number | null;
  /** Maximum bound of the 95% confidence interval for AUC */
  aucMax95Ci?: number | null;
  /** Antagonist confirmation data flag */
  antConfirmationDataFlag?: string | null;
  /** Confidence score */
  confScore?: number | null;
  /** Digital Object Identifier for reference */
  doi?: string | null;
  /** PubMed ID for reference */
  pmid?: number | null;
  /** Reference name or citation */
  refName?: string | null;
  /** Average Z-score */
  avgZcore?: number | null;
  /** Median cytotoxicity in micromolar */
  cytotoxMedianUm?: number | null;
  /** Lower bound cytotoxicity in micromolar */
  cytotoxLowerBoundUm?: number | null;
  /** Number of cytotoxicity assays hit */
  cytotoxAssaysHit?: number | null;
  /** Median pseudo AC50 value */
  pseudoAc50Median?: number | null;
  /** Minimum pseudo AC50 value */
  pseudoAc50Min?: number | null;
  /** Median pseudo AC10 value */
  pseudoAc10Median?: number | null;
  /** Minimum pseudo AC10 value */
  pseudoAc10Min?: number | null;
  /** Median pseudo ACC value */
  pseudoAccMedian?: number | null;
  /** Minimum pseudo ACC value */
  pseudoAccMin?: number | null;
  /** Median pseudo ACB value */
  pseudoAcbMedian?: number | null;
  /** Minimum pseudo ACB value */
  pseudoAcbMin?: number | null;
  /** Maximum receptor type */
  maximumReceptor?: string | null;
  /** Number of assays tested */
  nAssaysTested?: number | null;
  /** Number of assays hit */
  nAssaysHit?: number | null;
  /** Number of assays hit with high Z-score */
  nAssaysHitHiZ?: number | null;
  /** Number of assays hit with low Z-score */
  nAssaysHitLoZ?: number | null;
  /** Date when data was exported */
  exportDate: Date;
  /** Version of the data */
  dataVersion: string;
  /** @default "cipher-toxcast-ar" */
  projection?: "cipher-toxcast-ar";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const toxcastArPathwayModelNavigatorResponseSchema: Schema<ToxcastArPathwayModelNavigatorResponse> =
  s.object<ToxcastArPathwayModelNavigatorResponse>(
    {
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      mode: s.optionalNullable(s.string()),
      auc: s.optionalNullable(s.float64()),
      aucMin95Ci: s.optionalNullable(s.float64()),
      aucMax95Ci: s.optionalNullable(s.float64()),
      antConfirmationDataFlag: s.optionalNullable(s.string()),
      confScore: s.optionalNullable(s.int()),
      doi: s.optionalNullable(s.string()),
      pmid: s.optionalNullable(s.int()),
      refName: s.optionalNullable(s.string()),
      avgZcore: s.optionalNullable(s.float64()),
      cytotoxMedianUm: s.optionalNullable(s.float64()),
      cytotoxLowerBoundUm: s.optionalNullable(s.float64()),
      cytotoxAssaysHit: s.optionalNullable(s.int()),
      pseudoAc50Median: s.optionalNullable(s.float64()),
      pseudoAc50Min: s.optionalNullable(s.float64()),
      pseudoAc10Median: s.optionalNullable(s.float64()),
      pseudoAc10Min: s.optionalNullable(s.float64()),
      pseudoAccMedian: s.optionalNullable(s.float64()),
      pseudoAccMin: s.optionalNullable(s.float64()),
      pseudoAcbMedian: s.optionalNullable(s.float64()),
      pseudoAcbMin: s.optionalNullable(s.float64()),
      maximumReceptor: s.optionalNullable(s.string()),
      nAssaysTested: s.optionalNullable(s.int()),
      nAssaysHit: s.optionalNullable(s.int()),
      nAssaysHitHiZ: s.optionalNullable(s.int()),
      nAssaysHitLoZ: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("cipher-toxcast-ar"), "cipher-toxcast-ar"),
      _keysMap: {
        aucMin95Ci: "aucMin95ci",
        aucMax95Ci: "aucMax95ci",
      },
    },
    { additionalProperties: s.json() },
  );
