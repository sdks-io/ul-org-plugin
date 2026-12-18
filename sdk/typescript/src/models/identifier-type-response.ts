import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Identifier type metadata from CIIW Chemistry (cichem_views.mv_identifier_types) */
export type IdentifierTypeResponse = {
  /** Data Platform surrogate key */
  id: number;
  /** Name of identifier type */
  name?: string | null;
  /** Description of identifier type */
  description?: string | null;
  /** F-string URL template for identifier hyperlinks */
  urlTemplate?: string | null;
  /** Sort order for identifier types (ascending, lower first) */
  sortOrder?: number | null;
  /** Date of export */
  exportDate: string;
  /** Version of the data */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const identifierTypeResponseSchema: Schema<IdentifierTypeResponse> = s.object<IdentifierTypeResponse>(
  {
    id: s.int(),
    name: s.optionalNullable(s.string()),
    description: s.optionalNullable(s.string()),
    urlTemplate: s.optionalNullable(s.string()),
    sortOrder: s.optionalNullable(s.int()),
    exportDate: s.dateOnly(),
    dataVersion: s.string(),
  },
  { additionalProperties: s.json() },
);
