import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  mcRepresentativeSampleNavigatorMbcDistHistoResponseSchema,
  type McRepresentativeSampleNavigatorMbcDistHistoResponse,
} from "./mc-representative-sample-navigator-mbc-dist-histo-response.js";

/** Search response wrapper for mc representative sample cipher-mbc-dist-histo projection */
export type McRepresentativeSampleNavigatorMbcDistHistoSearchResponse = {
  data?: McRepresentativeSampleNavigatorMbcDistHistoResponse[];
  total?: number;
  suggestions?: string[];
  /** @default "cipher-mbc-dist-histo" */
  projection?: "cipher-mbc-dist-histo";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcRepresentativeSampleNavigatorMbcDistHistoSearchResponseSchema: Schema<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse> =
  s.object<McRepresentativeSampleNavigatorMbcDistHistoSearchResponse>(
    {
      data: s.optional(s.array(s.lazy(() => mcRepresentativeSampleNavigatorMbcDistHistoResponseSchema))),
      total: s.optional(s.int()),
      suggestions: s.optional(s.array(s.string())),
      projection: s.defaulted(s.literal("cipher-mbc-dist-histo"), "cipher-mbc-dist-histo"),
    },
    { additionalProperties: s.json() },
  );
