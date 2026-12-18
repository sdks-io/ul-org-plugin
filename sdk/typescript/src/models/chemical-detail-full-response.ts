import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Core chemical and compound data from CIIW chemistry (dp.dp_chemical_details) */
export type ChemicalDetailFullResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Database ID for chemical (internal) */
  chemicalId?: number | null;
  /** PubChem compound identifier (CID) */
  pubchemCid?: number | null;
  /** Formatted checksum string ID for chemical */
  cichemId: string;
  /** Formatted checksum string ID for compound (nullable) */
  cicompId?: string | null;
  /** CAS Registry Number of the chemical */
  casrn: string;
  /** DSSTox compound identifier (DTXCID) */
  dtxcid?: string | null;
  /** DSSTox substance identifier (DTXSID) */
  dtxsid: string;
  /** ChEMBL identifier */
  chemblId?: string | null;
  /** Primary name of the chemical */
  primaryName?: string | null;
  /** Systematic name of the compound (nullable) */
  systematicName?: string | null;
  /** Molecular formula of the compound (nullable) */
  molFormula?: string | null;
  /** Monoisotopic mass of the compound (nullable) */
  monoisotopicMass?: number | null;
  /** Average mass of the compound (nullable) */
  averageMass?: number | null;
  /** SMILES representation of the compound (nullable) */
  smiles?: string | null;
  /** InChIKey of the compound (nullable) */
  inchikey?: string | null;
  /** InChI string of the compound (nullable) */
  inchi?: string | null;
  /** Molfile (V3000) of the compound (nullable) */
  molfile?: string | null;
  /** QC level name for the chemical */
  qcLevelName?: string | null;
  /** QC level description for the chemical */
  qcLevelDescription?: string | null;
  /** QC level weight for the chemical */
  qcLevelWeight?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalDetailFullResponseSchema: Schema<ChemicalDetailFullResponse> =
  s.object<ChemicalDetailFullResponse>(
    {
      id: s.int(),
      chemicalId: s.optionalNullable(s.int()),
      pubchemCid: s.optionalNullable(s.int()),
      cichemId: s.string(),
      cicompId: s.optionalNullable(s.string()),
      casrn: s.string(),
      dtxcid: s.optionalNullable(s.string()),
      dtxsid: s.string(),
      chemblId: s.optionalNullable(s.string()),
      primaryName: s.optionalNullable(s.string()),
      systematicName: s.optionalNullable(s.string()),
      molFormula: s.optionalNullable(s.string()),
      monoisotopicMass: s.optionalNullable(s.float64()),
      averageMass: s.optionalNullable(s.float64()),
      smiles: s.optionalNullable(s.string()),
      inchikey: s.optionalNullable(s.string()),
      inchi: s.optionalNullable(s.string()),
      molfile: s.optionalNullable(s.string()),
      qcLevelName: s.optionalNullable(s.string()),
      qcLevelDescription: s.optionalNullable(s.string()),
      qcLevelWeight: s.optionalNullable(s.float64()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
