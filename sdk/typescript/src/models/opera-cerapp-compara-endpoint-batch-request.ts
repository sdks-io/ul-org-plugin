import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for OPERA CERAPP/CoMPARA endpoint predictions by cichem_id list */
export type OperaCerappComparaEndpointBatchRequest = {
  /** List of cichem_id values to look up */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const operaCerappComparaEndpointBatchRequestProperties: s.Shape<OperaCerappComparaEndpointBatchRequest> = {
  cichemIds: s.array(s.string()),
};

export const operaCerappComparaEndpointBatchRequestInternalSchema: Schema<OperaCerappComparaEndpointBatchRequest> =
  s.object<OperaCerappComparaEndpointBatchRequest>(operaCerappComparaEndpointBatchRequestProperties, {
    additionalProperties: s.json(),
  });

export const operaCerappComparaEndpointBatchRequestSchema: Schema<OperaCerappComparaEndpointBatchRequest> =
  s.lazySchema(() =>
    s.object<OperaCerappComparaEndpointBatchRequest>(
      {
        ...operaCerappComparaEndpointBatchRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
