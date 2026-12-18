import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Cipher projection of OPERA CERAPP/CoMPARA endpoint predictions (optimized for Navigator UI) */
export type OperaCerappComparaEndpointNavigatorResponse = {
  /** Model type */
  modelType?: string | null;
  /** Model name */
  model?: string | null;
  /** Endpoint name */
  endpoint?: string | null;
  /** Mode */
  mode?: string | null;
  /** Prediction value */
  prediction?: number | null;
  /** Prediction type */
  predictionType?: string | null;
  /** Applicability domain reliability */
  adReliability?: string | null;
  /** Applicability domain flag */
  adFlag?: boolean | null;
  /** Applicability domain index */
  adIndex?: number | null;
  /** Confidence index */
  confIndex?: number | null;
  /** OPERA version */
  operaVersion?: string | null;
  /** Array of CAS neighbor identifiers */
  casNeighbors?: string[] | null;
  /** Array of InChI key neighbor identifiers */
  inchiKeyNeighbors?: string[] | null;
  /** Array of DTXSID neighbor identifiers */
  dtxsidNeighbors?: string[] | null;
  /** Array of experimental neighbor values */
  expNeighbors?: string[] | null;
  /** Array of prediction neighbor values */
  predNeighbors?: string[] | null;
  /** Data export date (ISO-8601 timestamp) */
  exportDate: Date;
  /** Data version */
  dataVersion: string;
  /** @default "cipher-compara" */
  projection?: "cipher-compara";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const operaCerappComparaEndpointNavigatorResponseSchema: Schema<OperaCerappComparaEndpointNavigatorResponse> =
  s.object<OperaCerappComparaEndpointNavigatorResponse>(
    {
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      mode: s.optionalNullable(s.string()),
      prediction: s.optionalNullable(s.int()),
      predictionType: s.optionalNullable(s.string()),
      adReliability: s.optionalNullable(s.string()),
      adFlag: s.optionalNullable(s.boolean()),
      adIndex: s.optionalNullable(s.float64()),
      confIndex: s.optionalNullable(s.float64()),
      operaVersion: s.optionalNullable(s.string()),
      casNeighbors: s.optionalNullable(s.array(s.string())),
      inchiKeyNeighbors: s.optionalNullable(s.array(s.string())),
      dtxsidNeighbors: s.optionalNullable(s.array(s.string())),
      expNeighbors: s.optionalNullable(s.array(s.string())),
      predNeighbors: s.optionalNullable(s.array(s.string())),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("cipher-compara"), "cipher-compara"),
    },
    { additionalProperties: s.json() },
  );
