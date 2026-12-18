import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Chemical summary row for integrating a collection's chemicals, drawn from the chemical details
 * data
 */
export type CollectionChemicalIntegrateResponse = {
  /** Database ID for chemical (internal) */
  chemicalId?: number | null;
  /** PubChem compound identifier (CID) */
  pubchemCid?: number | null;
  /** Formatted checksum string ID for chemical */
  cichemId: string;
  /** DSSTox substance identifier (DTXSID) */
  dtxsid: string;
  /** Primary name of the chemical */
  primaryName?: string | null;
  /** CAS Registry Number of the chemical */
  casrn: string;
  /** Systematic name of the compound (nullable) */
  systematicName?: string | null;
  /** InChIKey of the compound (nullable) */
  inchikey?: string | null;
  /** SMILES representation of the compound (nullable) */
  smiles?: string | null;
  /** QC level name for the chemical */
  qcLevelName?: string | null;
  /** QC level description for the chemical */
  qcLevelDescription?: string | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const collectionChemicalIntegrateResponseSchema: Schema<CollectionChemicalIntegrateResponse> =
  s.object<CollectionChemicalIntegrateResponse>(
    {
      chemicalId: s.optionalNullable(s.int()),
      pubchemCid: s.optionalNullable(s.int()),
      cichemId: s.string(),
      dtxsid: s.string(),
      primaryName: s.optionalNullable(s.string()),
      casrn: s.string(),
      systematicName: s.optionalNullable(s.string()),
      inchikey: s.optionalNullable(s.string()),
      smiles: s.optionalNullable(s.string()),
      qcLevelName: s.optionalNullable(s.string()),
      qcLevelDescription: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
