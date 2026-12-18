import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Detail projection of ToxCast AR pathway model (all fields including confidence intervals,
 * cytotoxicity, and pseudo AC metrics)
 */
export type ToxcastArPathwayModelDetailResponse = {
  /** Unique identifier for the model record */
  id: number;
  /** CIChem chemical identifier */
  cichemId: string;
  /** Type of model used */
  modelType?: string | null;
  /** Model name or identifier */
  model?: string | null;
  /** Biological endpoint measured */
  endpoint?: string | null;
  /** Mode of agonist activity */
  agonistMode?: string | null;
  /** Area under the curve for agonist activity */
  aucAgonist?: number | null;
  /** Minimum 95% confidence interval for agonist AUC */
  aucAgonistMin95Ci?: number | null;
  /** Maximum 95% confidence interval for agonist AUC */
  aucAgonistMax95Ci?: number | null;
  /** Mode of antagonist activity */
  antagonistMode?: string | null;
  /** Area under the curve for antagonist activity */
  aucAntagonist?: number | null;
  /** Minimum 95% confidence interval for antagonist AUC */
  aucAntagonistMin95Ci?: number | null;
  /** Maximum 95% confidence interval for antagonist AUC */
  aucAntagonistMax95Ci?: number | null;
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
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const toxcastArPathwayModelDetailResponseSchema: Schema<ToxcastArPathwayModelDetailResponse> =
  s.object<ToxcastArPathwayModelDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      agonistMode: s.optionalNullable(s.string()),
      aucAgonist: s.optionalNullable(s.float64()),
      aucAgonistMin95Ci: s.optionalNullable(s.float64()),
      aucAgonistMax95Ci: s.optionalNullable(s.float64()),
      antagonistMode: s.optionalNullable(s.string()),
      aucAntagonist: s.optionalNullable(s.float64()),
      aucAntagonistMin95Ci: s.optionalNullable(s.float64()),
      aucAntagonistMax95Ci: s.optionalNullable(s.float64()),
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
      projection: s.defaulted(s.literal("detail"), "detail"),
      _keysMap: {
        aucAgonistMin95Ci: "aucAgonistMin95ci",
        aucAgonistMax95Ci: "aucAgonistMax95ci",
        aucAntagonistMin95Ci: "aucAntagonistMin95ci",
        aucAntagonistMax95Ci: "aucAntagonistMax95ci",
      },
    },
    { additionalProperties: s.json() },
  );
