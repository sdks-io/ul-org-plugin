import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for OPERA CatMOS endpoint predictions by cichem_id list */
export type OperaCatmosEndpointBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const operaCatmosEndpointBatchRequestProperties: s.Shape<OperaCatmosEndpointBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const operaCatmosEndpointBatchRequestInternalSchema: Schema<OperaCatmosEndpointBatchRequest> =
  s.object<OperaCatmosEndpointBatchRequest>(operaCatmosEndpointBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const operaCatmosEndpointBatchRequestSchema: Schema<OperaCatmosEndpointBatchRequest> = s.lazySchema(
  () =>
    s.object<OperaCatmosEndpointBatchRequest>(
      {
        ...operaCatmosEndpointBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
);
