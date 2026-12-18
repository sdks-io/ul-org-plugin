import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Detail projection of OPERA CatMOS endpoint predictions (all fields including array columns) */
export type OperaCatmosEndpointDetailResponse = {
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
  /** LD50 range */
  ld50Range?: string | null;
  /** LD50 lower bound */
  ld50Lower?: number | null;
  /** LD50 upper bound */
  ld50Upper?: number | null;
  /** Applicability domain flag */
  adFlag?: boolean | null;
  /** Applicability domain index */
  adIndex?: number | null;
  /** Confidence index */
  confIndex?: number | null;
  /** OPERA version */
  operaVersion?: string | null;
  /** VT prediction */
  vtPred?: number | null;
  /** NT prediction */
  ntPred?: number | null;
  /** EPA prediction */
  epaPred?: number | null;
  /** GHS prediction */
  ghsPred?: number | null;
  /** CAS neighbors array */
  casNeighbors?: string[] | null;
  /** InChI key neighbors array */
  inchiKeyNeighbors?: string[] | null;
  /** DTXSID neighbors array */
  dtxsidNeighbors?: string[] | null;
  /** Experimental neighbors array */
  expNeighbors?: string[] | null;
  /** Prediction neighbors array */
  predNeighbors?: number[] | null;
  /** Molecule identifier */
  moleculeId?: number | null;
  /** InChI key */
  inchikey?: string | null;
  /** Original SMILES */
  originalSmiles?: string | null;
  /** Number of connected components */
  numConnectedComponents?: number | null;
  /** Canonical QSAR-ready structure */
  canonicalQsarr?: string | null;
  /** InChI code QSAR-ready */
  inchiCodeQsarr?: string | null;
  /** InChI key QSAR-ready */
  inchiKeyQsarr?: string | null;
  /** Salt or solvent */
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

export const operaCatmosEndpointDetailResponseSchema: Schema<OperaCatmosEndpointDetailResponse> =
  s.object<OperaCatmosEndpointDetailResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      modelType: s.optionalNullable(s.string()),
      model: s.optionalNullable(s.string()),
      endpoint: s.optionalNullable(s.string()),
      mode: s.optionalNullable(s.string()),
      prediction: s.optionalNullable(s.float64()),
      predictionType: s.optionalNullable(s.string()),
      adReliability: s.optionalNullable(s.string()),
      ld50Range: s.optionalNullable(s.string()),
      ld50Lower: s.optionalNullable(s.float64()),
      ld50Upper: s.optionalNullable(s.float64()),
      adFlag: s.optionalNullable(s.boolean()),
      adIndex: s.optionalNullable(s.float64()),
      confIndex: s.optionalNullable(s.float64()),
      operaVersion: s.optionalNullable(s.string()),
      vtPred: s.optionalNullable(s.int()),
      ntPred: s.optionalNullable(s.int()),
      epaPred: s.optionalNullable(s.int()),
      ghsPred: s.optionalNullable(s.int()),
      casNeighbors: s.optionalNullable(s.array(s.string())),
      inchiKeyNeighbors: s.optionalNullable(s.array(s.string())),
      dtxsidNeighbors: s.optionalNullable(s.array(s.string())),
      expNeighbors: s.optionalNullable(s.array(s.string())),
      predNeighbors: s.optionalNullable(s.array(s.float64())),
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
