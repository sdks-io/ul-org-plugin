import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Curated assay lists with member endpoints (aeid) and endpoint counts. */
export type AssayListSummaryResponse = {
  /** Surrogate bigint row key for this materialized view (ROW_NUMBER) */
  id: number;
  /** invitrodb assay list (collection) id */
  assayListId?: number | null;
  /** Assay collection (list) name */
  name?: string | null;
  /** Assay collection (list) description */
  description?: string | null;
  /** invitrodb assay endpoint id (aeid) */
  aeid?: number | null;
  /** Number of assay endpoints defined in the collection */
  nAssayEndpointsInList?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assayListSummaryResponseSchema: Schema<AssayListSummaryResponse> =
  s.object<AssayListSummaryResponse>(
    {
      id: s.int(),
      assayListId: s.optionalNullable(s.int()),
      name: s.optionalNullable(s.string()),
      description: s.optionalNullable(s.string()),
      aeid: s.optionalNullable(s.int()),
      nAssayEndpointsInList: s.optionalNullable(s.int()),
    },
    { additionalProperties: s.json() },
  );
