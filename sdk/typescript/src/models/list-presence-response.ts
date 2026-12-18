import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** List presence data for chemicals in CiExpo-Use */
export type ListPresenceResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** Title of source document reporting functional use */
  documentTitle?: string | null;
  /** List presence keywords associated with chemical list in source document */
  documentKeywords?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Document type */
  documentType?: string | null;
  /** Organization */
  organization?: string | null;
  /** Document date */
  documentDate?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const listPresenceResponseSchema: Schema<ListPresenceResponse> = s.object<ListPresenceResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    documentTitle: s.optionalNullable(s.string()),
    documentKeywords: s.optionalNullable(s.string()),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
    documentType: s.optionalNullable(s.string()),
    organization: s.optionalNullable(s.string()),
    documentDate: s.optionalNullable(s.string()),
  },
  { additionalProperties: s.json() },
);
