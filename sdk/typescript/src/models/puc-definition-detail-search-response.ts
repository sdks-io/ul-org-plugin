import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  pucDefinitionDetailResponseSchema,
  type PucDefinitionDetailResponse,
} from "./puc-definition-detail-response.js";

/** Search response for PUC definitions */
export type PucDefinitionDetailSearchResponse = {
  /** List of PUC definition records */
  data?: PucDefinitionDetailResponse[];
  /** Total number of matching records */
  total?: number;
  /** Suggested alternatives or corrections */
  suggestions?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const pucDefinitionDetailSearchResponseSchema: Schema<PucDefinitionDetailSearchResponse> =
  s.object<PucDefinitionDetailSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => pucDefinitionDetailResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
    },
    { additionalProperties: s.json() },
  );
