import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Toxicokinetic parameters predicted using HTTK models (including metadata). */
export type HttkFullResponse = {
  /** Surrogate row identifier for the materialized view. */
  id: number;
  /** Internal chemical identifier used by Chemical Insights. */
  cichemId: string;
  /** Description of the toxicokinetic parameter (e.g. half-life, total clearance). */
  httkParameter?: string | null;
  /** Value of the parameter. */
  httkValue?: string | null;
  /** Units of the parameter value. */
  units?: string | null;
  /** Species for which the prediction was made. */
  httkSpecies?: string | null;
  /** Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). */
  datasourcespecies?: string | null;
  /** Digital Object Identifier (DOI) of the reference for the HTTK data, if available. */
  httkRefDoi?: string | null;
  /** PubMed ID (PMID) of the reference for the HTTK data, if available. */
  httkRefPid?: string | null;
  /** Citation text for the reference for the HTTK data. */
  httkReference?: string | null;
  /** Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). */
  model?: string | null;
  /** Digital Object Identifier (DOI) of the reference describing the model, if available. */
  modelRefDoi?: string | null;
  /** PubMed ID (PMID) of the reference describing the model, if available. */
  modelRefPmid?: string | null;
  /** Citation text for the reference describing the model. */
  modelRef?: string | null;
  /** Percentile of the population represented by this cohort/simulation. */
  percentile?: string | null;
  /** Species represented by the cohort (e.g. human, rat). */
  cohortSpecies?: string | null;
  /** Source of the population data used to build the cohort. */
  cohortSource?: string | null;
  /** Free-text description of the cohort. */
  description?: string | null;
  /** Whether the Monte Carlo simulation includes measurement uncertainty. */
  uncertainty?: boolean | null;
  /** Whether the Monte Carlo simulation includes biological variability. */
  variability?: boolean | null;
  /** Date this materialized view was refreshed/exported. */
  exportDate: string;
  /** Semantic version of the data contract for this materialized view. */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httkFullResponseSchema: Schema<HttkFullResponse> = s.object<HttkFullResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    httkParameter: s.optionalNullable(s.string()),
    httkValue: s.optionalNullable(s.string()),
    units: s.optionalNullable(s.string()),
    httkSpecies: s.optionalNullable(s.string()),
    datasourcespecies: s.optionalNullable(s.string()),
    httkRefDoi: s.optionalNullable(s.string()),
    httkRefPid: s.optionalNullable(s.string()),
    httkReference: s.optionalNullable(s.string()),
    model: s.optionalNullable(s.string()),
    modelRefDoi: s.optionalNullable(s.string()),
    modelRefPmid: s.optionalNullable(s.string()),
    modelRef: s.optionalNullable(s.string()),
    percentile: s.optionalNullable(s.string()),
    cohortSpecies: s.optionalNullable(s.string()),
    cohortSource: s.optionalNullable(s.string()),
    description: s.optionalNullable(s.string()),
    uncertainty: s.optionalNullable(s.boolean()),
    variability: s.optionalNullable(s.boolean()),
    exportDate: s.dateOnly(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
