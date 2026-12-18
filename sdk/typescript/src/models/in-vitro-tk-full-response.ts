import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** In vitro measurements of toxicokinetic properties (including metadata). */
export type InVitroTkFullResponse = {
  /** Internal chemical identifier used by Chemical Insights. */
  cichemId: string;
  /** Citation text for the reference for the in vitro data. */
  reference?: string | null;
  /** PubMed ID (PMID) of the reference for the in vitro data, if available. */
  pmid?: string | null;
  /** Digital Object Identifier (DOI) of the reference for the in vitro data, if available. */
  doi?: string | null;
  /** Description of the parameter (e.g. Clint, fup, Caco-2 permeability). */
  invitrotkParameter?: string | null;
  /** Whether the value is a measurement or a prediction. */
  invitrotkType?: string | null;
  /** Value of the parameter. */
  invitrotkValue?: number | null;
  /** Units of the parameter value. */
  units?: string | null;
  /** Species for which the measurement was made. */
  species?: string | null;
  /** Date this materialized view was refreshed/exported. */
  exportDate: string;
  /** Semantic version of the data contract for this materialized view. */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVitroTkFullResponseSchema: Schema<InVitroTkFullResponse> = s.object<InVitroTkFullResponse>(
  {
    cichemId: s.string(),
    reference: s.optionalNullable(s.string()),
    pmid: s.optionalNullable(s.string()),
    doi: s.optionalNullable(s.string()),
    invitrotkParameter: s.optionalNullable(s.string()),
    invitrotkType: s.optionalNullable(s.string()),
    invitrotkValue: s.optionalNullable(s.float64()),
    units: s.optionalNullable(s.string()),
    species: s.optionalNullable(s.string()),
    exportDate: s.dateOnly(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
