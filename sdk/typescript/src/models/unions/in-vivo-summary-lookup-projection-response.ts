import * as s from "../../core/validation/index.js";
import type { Schema } from "../../core/validation/schema.js";
import {
  inVivoDoseResponseSearchResponseSchema,
  type InVivoDoseResponseSearchResponse,
} from "../in-vivo-dose-response-search-response.js";
import {
  inVivoEndocrineScreeningSearchResponseSchema,
  type InVivoEndocrineScreeningSearchResponse,
} from "../in-vivo-endocrine-screening-search-response.js";
import {
  inVivoHumanSearchResponseSchema,
  type InVivoHumanSearchResponse,
} from "../in-vivo-human-search-response.js";
import {
  inVivoMortalityResponseSearchResponseSchema,
  type InVivoMortalityResponseSearchResponse,
} from "../in-vivo-mortality-response-search-response.js";
import {
  inVivoNavigatorSearchResponseSchema,
  type InVivoNavigatorSearchResponse,
} from "../in-vivo-navigator-search-response.js";
import {
  inVivoSummaryDetailSearchResponseSchema,
  type InVivoSummaryDetailSearchResponse,
} from "../in-vivo-summary-detail-search-response.js";

/**
 * In vivo summary search wrapper for GET and POST by CiChem ID; the projection property selects the
 * variant.
 */
export type InVivoSummaryLookupProjectionResponse =
  | (InVivoSummaryDetailSearchResponse & { projection: "detail" })
  | (InVivoNavigatorSearchResponse & { projection: "cipher-exec-summary" })
  | (InVivoHumanSearchResponse & { projection: "in-vivo-human" })
  | (InVivoDoseResponseSearchResponse & { projection: "in-vivo-dose-response" })
  | (InVivoEndocrineScreeningSearchResponse & { projection: "in-vivo-endocrine-screening" })
  | (InVivoMortalityResponseSearchResponse & { projection: "in-vivo-mortality-response" });

export const inVivoSummaryLookupProjectionResponseSchema: Schema<InVivoSummaryLookupProjectionResponse> =
  s.discriminatedUnion<InVivoSummaryLookupProjectionResponse>("projection", {
    detail: inVivoSummaryDetailSearchResponseSchema,
    "cipher-exec-summary": inVivoNavigatorSearchResponseSchema,
    "in-vivo-human": inVivoHumanSearchResponseSchema,
    "in-vivo-dose-response": inVivoDoseResponseSearchResponseSchema,
    "in-vivo-endocrine-screening": inVivoEndocrineScreeningSearchResponseSchema,
    "in-vivo-mortality-response": inVivoMortalityResponseSearchResponseSchema,
  });
