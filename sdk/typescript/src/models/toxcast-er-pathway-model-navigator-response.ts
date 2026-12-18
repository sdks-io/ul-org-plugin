import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Cipher projection of ToxCast ER pathway model, flattened for UI presentation */
export type ToxcastErPathwayModelNavigatorResponse = {
  /** Type of model used */
  modelType?: string | null;
  /** Model name or identifier */
  model?: string | null;
  /** Biological endpoint measured */
  endpoint?: string | null;
  /** Mode of action */
  mode?: string | null;
  /** Area under the curve for agonist activity */
  auc?: number | null;
  /** Minimum bound of the 95% confidence interval for AUC */
  aucMin95Ci?: number | null;
  /** Maximum bound of the 95% confidence interval for AUC */
  aucMax95Ci?: number | null;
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
  /** @default "cipher-toxcast-er" */
  projection?: "cipher-toxcast-er";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const toxcastErPathwayModelNavigatorResponseSchema: Schema<ToxcastErPathwayModelNavigatorResponse> =
  s.object<ToxcastErPathwayModelNavigatorResponse>(
    {
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      mode: s.optionalNullable(s.string()),
      auc: s.optionalNullable(s.float64()),
      aucMin95Ci: s.optionalNullable(s.float64()),
      aucMax95Ci: s.optionalNullable(s.float64()),
      doi: s.optionalNullable(s.string()),
      pmid: s.optionalNullable(s.int()),
      refName: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("cipher-toxcast-er"), "cipher-toxcast-er"),
      _keysMap: {
        aucMin95Ci: "aucMin95ci",
        aucMax95Ci: "aucMax95ci",
      },
    },
    { additionalProperties: s.json() },
  );
