import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** IVIVE factors predicted with HTTK (including metadata). */
export type IviveFullResponse = {
  /** Internal chemical identifier used by Chemical Insights. */
  cichemId: string;
  /** Citation text for the reference for the IVIVE data. */
  reference?: string | null;
  /** PubMed ID (PMID) of the reference for the IVIVE data, if available. */
  pmid?: string | null;
  /** Digital Object Identifier (DOI) of the reference for the IVIVE data, if available. */
  doi?: string | null;
  /** Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). */
  model?: string | null;
  /** Digital Object Identifier (DOI) of the reference describing the model, if available. */
  modelRefDoi?: string | null;
  /** PubMed ID (PMID) of the reference describing the model, if available. */
  modelRefPmid?: string | null;
  /** Citation text for the reference describing the model. */
  modelRef?: string | null;
  /** Percentile of the population represented by this cohort/simulation. */
  cohortPercentile?: string | null;
  /** Species represented by the cohort (e.g. human, rat). */
  cohortSpecies?: string | null;
  /** Source of the population data used to build the cohort. */
  cohortSource?: string | null;
  /** Free-text description of the cohort. */
  cohortDescription?: string | null;
  /** Description of the route of exposure (e.g. oral, dermal, inhalation). */
  routeDescription?: string | null;
  /** Units of the unit exposure magnitude (e.g. mg/kg/day, ppm). */
  routeUnits?: string | null;
  /** Magnitude of the unit exposure used for the Css calculation. */
  routeMagnitude?: number | null;
  /** Description of the predicted parameter (e.g. Css). */
  iviveParameter?: string | null;
  /** Whether the value is a measurement or a prediction. */
  iviveType?: string | null;
  /** Value of the parameter. */
  iviveValue?: number | null;
  /** Whether an in vivo measured oral bioavailability (Foral) was used for this calculation. */
  invivoforal?: boolean | null;
  /** Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix. */
  httkbasis?: string | null;
  /** Units of the parameter value. */
  iviveUnits?: string | null;
  /** Species for which the prediction was made. */
  iviveSpecies?: string | null;
  /** Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). */
  datasourcespecies?: string | null;
  /** Date this materialized view was refreshed/exported. */
  exportDate: string;
  /** Semantic version of the data contract for this materialized view. */
  dataVersion: string;
  /** Whether the Monte Carlo simulation includes measurement uncertainty. */
  cohortUncertainty?: boolean | null;
  /** Whether the Monte Carlo simulation includes biological variability. */
  cohortVariability?: boolean | null;
  /** Route of exposure (e.g. oral, dermal, inhalation). */
  route?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const iviveFullResponseSchema: Schema<IviveFullResponse> = s.object<IviveFullResponse>(
  {
    cichemId: s.string(),
    reference: s.optionalNullable(s.string()),
    pmid: s.optionalNullable(s.string()),
    doi: s.optionalNullable(s.string()),
    model: s.optionalNullable(s.string()),
    modelRefDoi: s.optionalNullable(s.string()),
    modelRefPmid: s.optionalNullable(s.string()),
    modelRef: s.optionalNullable(s.string()),
    cohortPercentile: s.optionalNullable(s.string()),
    cohortSpecies: s.optionalNullable(s.string()),
    cohortSource: s.optionalNullable(s.string()),
    cohortDescription: s.optionalNullable(s.string()),
    routeDescription: s.optionalNullable(s.string()),
    routeUnits: s.optionalNullable(s.string()),
    routeMagnitude: s.optionalNullable(s.float64()),
    iviveParameter: s.optionalNullable(s.string()),
    iviveType: s.optionalNullable(s.string()),
    iviveValue: s.optionalNullable(s.float64()),
    invivoforal: s.optionalNullable(s.boolean()),
    httkbasis: s.optionalNullable(s.string()),
    iviveUnits: s.optionalNullable(s.string()),
    iviveSpecies: s.optionalNullable(s.string()),
    datasourcespecies: s.optionalNullable(s.string()),
    exportDate: s.dateOnly(),
    dataVersion: s.string(),
    cohortUncertainty: s.optionalNullable(s.boolean()),
    cohortVariability: s.optionalNullable(s.boolean()),
    route: s.optionalNullable(s.string()),
  },
  { additionalProperties: s.json() },
);
