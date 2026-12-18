import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Batch lookup request for in vivo summary records by cichem_id */
export type InVivoSummaryBatchByCichemIdRequest = {
  /** List of cichem_id values (required, non-empty) */
  cichemIds: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const inVivoSummaryBatchByCichemIdRequestProperties: s.Shape<InVivoSummaryBatchByCichemIdRequest> = {
  cichemIds: s.array(s.string()),
};

export const inVivoSummaryBatchByCichemIdRequestInternalSchema: Schema<InVivoSummaryBatchByCichemIdRequest> =
  s.object<InVivoSummaryBatchByCichemIdRequest>(inVivoSummaryBatchByCichemIdRequestProperties, {
    additionalProperties: s.json(),
  });

export const inVivoSummaryBatchByCichemIdRequestSchema: Schema<InVivoSummaryBatchByCichemIdRequest> =
  s.lazySchema(() =>
    s.object<InVivoSummaryBatchByCichemIdRequest>(
      {
        ...inVivoSummaryBatchByCichemIdRequestProperties,
        cichemIds: s.array(s.string()).check(s.minLength(1), s.maxLength(2000)),
      },
      { additionalProperties: s.json() },
    ),
  );
