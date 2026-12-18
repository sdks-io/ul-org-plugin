import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Detail projection of OPERA CERAPP/CoMPARA endpoint predictions (all fields including arrays) */
export type OperaCerappComparaEndpointDetailResponse = {
  /** Internal record identifier */
  id: number;
  /** Chemical identifier (cichem_id) */
  cichemId: string;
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
  /** Molecule identifier */
  moleculeId?: number | null;
  /** InChI key */
  inchikey?: string | null;
  /** Original SMILES string */
  originalSmiles?: string | null;
  /** Number of connected components */
  numConnectedComponents?: number | null;
  /** Canonical QSAR-ready structure */
  canonicalQsarr?: string | null;
  /** InChI code QSAR-ready */
  inchiCodeQsarr?: string | null;
  /** InChI key QSAR-ready */
  inchiKeyQsarr?: string | null;
  /** Salt or solvent information */
  saltSolvent?: string | null;
  /** Salt or solvent identifier */
  saltSolventId?: number | null;
  /** QSAR-ready flag */
  isQsarReady?: boolean | null;
  /** Discard error message */
  discardError?: string | null;
  /** Monoisotopic mass */
  monoisotopicMass?: number | null;
  /** Average mass */
  averageMass?: number | null;
  /** Data export date (ISO-8601 timestamp) */
  exportDate: Date;
  /** Data version */
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const operaCerappComparaEndpointDetailResponseSchema: Schema<OperaCerappComparaEndpointDetailResponse> =
  s.object<OperaCerappComparaEndpointDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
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
      moleculeId: s.optionalNullable(s.int()),
      inchikey: s.optionalNullable(s.string()),
      originalSmiles: s.optionalNullable(s.string()),
      numConnectedComponents: s.optionalNullable(s.int()),
      canonicalQsarr: s.optionalNullable(s.string()),
      inchiCodeQsarr: s.optionalNullable(s.string()),
      inchiKeyQsarr: s.optionalNullable(s.string()),
      saltSolvent: s.optionalNullable(s.string()),
      saltSolventId: s.optionalNullable(s.int()),
      isQsarReady: s.optionalNullable(s.boolean()),
      discardError: s.optionalNullable(s.string()),
      monoisotopicMass: s.optionalNullable(s.float64()),
      averageMass: s.optionalNullable(s.float64()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
