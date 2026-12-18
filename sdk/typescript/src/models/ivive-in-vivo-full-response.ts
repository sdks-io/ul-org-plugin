import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** In vivo experimental measurements of toxicokinetic properties (including metadata). */
export type IviveInVivoFullResponse = {
  /** Internal chemical identifier used by Chemical Insights. */
  cichemId: string;
  /** Description of the toxicokinetic parameter (e.g. half-life, total clearance). */
  invivoParameter?: string | null;
  /** Value of the parameter. */
  invivoValue?: number | null;
  /** Species from which the data were derived (e.g. human, rat, mouse). */
  invivoSpecies?: string | null;
  /** Units of the parameter value. */
  invivoUnits?: string | null;
  /** Digital Object Identifier (DOI) of the reference, if available. */
  doi?: string | null;
  /** PubMed ID (PMID) of the reference, if available. */
  pmid?: string | null;
  /** Citation text for the reference. */
  reference?: string | null;
  /** Date this materialized view was refreshed/exported. */
  exportDate: string;
  /** Semantic version of the data contract for this materialized view. */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const iviveInVivoFullResponseSchema: Schema<IviveInVivoFullResponse> =
  s.object<IviveInVivoFullResponse>(
    {
      cichemId: s.string(),
      invivoParameter: s.optionalNullable(s.string()),
      invivoValue: s.optionalNullable(s.float64()),
      invivoSpecies: s.optionalNullable(s.string()),
      invivoUnits: s.optionalNullable(s.string()),
      doi: s.optionalNullable(s.string()),
      pmid: s.optionalNullable(s.string()),
      reference: s.optionalNullable(s.string()),
      exportDate: s.dateOnly(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
