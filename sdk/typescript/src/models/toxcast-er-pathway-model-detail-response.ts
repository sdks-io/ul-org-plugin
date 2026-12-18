import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Detail projection of ToxCast ER pathway model (all fields including threshold values and
 * references)
 */
export type ToxcastErPathwayModelDetailResponse = {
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
  /** Mode of action */
  mode?: string | null;
  /** Area under the curve for agonist activity */
  aucAgonist?: number | null;
  /** Minimum bar threshold */
  minbar?: number | null;
  /** Maximum bar threshold */
  maxbar?: number | null;
  /** Digital Object Identifier for reference */
  doi?: string | null;
  /** PubMed ID for reference */
  pmid?: number | null;
  /** Reference name or citation */
  refName?: string | null;
  /** Date when data was exported */
  exportDate: Date;
  /** Version of the data */
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const toxcastErPathwayModelDetailResponseSchema: Schema<ToxcastErPathwayModelDetailResponse> =
  s.object<ToxcastErPathwayModelDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      mode: s.optionalNullable(s.string()),
      aucAgonist: s.optionalNullable(s.float64()),
      minbar: s.optionalNullable(s.float64()),
      maxbar: s.optionalNullable(s.float64()),
      doi: s.optionalNullable(s.string()),
      pmid: s.optionalNullable(s.int()),
      refName: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
