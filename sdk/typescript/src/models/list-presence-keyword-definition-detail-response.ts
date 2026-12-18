import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

export type ListPresenceKeywordDefinitionDetailResponse = {
  /** Table primary key */
  id: number;
  /** List Presence Keyword */
  listPresenceKeyword?: string | null;
  /** List Presence Keyword definition */
  listPresenceKeywordDefinition?: string | null;
  /** List Presence Keyword kind */
  listPresenceKeywordKind?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const listPresenceKeywordDefinitionDetailResponseSchema: Schema<ListPresenceKeywordDefinitionDetailResponse> =
  s.object<ListPresenceKeywordDefinitionDetailResponse>(
    {
      id: s.int(),
      listPresenceKeyword: s.optionalNullable(s.string()),
      listPresenceKeywordDefinition: s.optionalNullable(s.string()),
      listPresenceKeywordKind: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
