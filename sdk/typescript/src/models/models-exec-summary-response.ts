import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Executive summary row indicating whether hazard model data is present for a chemical */
export type ModelsExecSummaryResponse = {
  /** Type of model */
  modelType?: string;
  /** Model name */
  model?: string;
  /** Presence flag: 1 when model data is present and positive/reliable, 0 otherwise */
  present?: number;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const modelsExecSummaryResponseProperties: s.Shape<ModelsExecSummaryResponse> = {
  modelType: s.optional(s.string()),
  model: s.optional(s.string()),
  present: s.optional(s.int()),
};

export const modelsExecSummaryResponseInternalSchema: Schema<ModelsExecSummaryResponse> =
  s.object<ModelsExecSummaryResponse>(modelsExecSummaryResponseProperties, {
    additionalProperties: s.json(),
  });

export const modelsExecSummaryResponseSchema: Schema<ModelsExecSummaryResponse> = s.lazySchema(() =>
  s.object<ModelsExecSummaryResponse>(
    {
      ...modelsExecSummaryResponseProperties,
      present: s.optional(s.int().check(s.gte(0), s.lte(1))),
    },
    { additionalProperties: s.json() },
  ),
);
