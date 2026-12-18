import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTPP category summary response */
export type HtppCategoryResponse = {
  /** Unique identifier */
  id: number;
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** Sample identifier */
  spid?: string | null;
  /** Species */
  species?: string | null;
  /** Cell type */
  cellType?: string | null;
  /** Category name */
  catName?: string | null;
  /** HTPP channel */
  htppChannel?: string | null;
  /** HTPP module */
  htppModule?: string | null;
  /** HTPP compartment */
  htppCompartment?: string | null;
  /** Hit call value */
  hitcall?: number | null;
  /** AC50 value */
  ac50?: number | null;
  /** Series name */
  seriesName?: string | null;
  /** Profile series name */
  profileSeriesName?: string | null;
  /** Study name */
  studyName?: string | null;
  /** Study source */
  studySource?: string | null;
  /** In vitro flag */
  isInVitro?: boolean | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const htppCategoryResponseSchema: Schema<HtppCategoryResponse> = s.object<HtppCategoryResponse>(
  {
    id: s.int(),
    cichemId: s.string(),
    spid: s.optionalNullable(s.string()),
    species: s.optionalNullable(s.string()),
    cellType: s.optionalNullable(s.string()),
    catName: s.optionalNullable(s.string()),
    htppChannel: s.optionalNullable(s.string()),
    htppModule: s.optionalNullable(s.string()),
    htppCompartment: s.optionalNullable(s.string()),
    hitcall: s.optionalNullable(s.float64()),
    ac50: s.optionalNullable(s.float64()),
    seriesName: s.optionalNullable(s.string()),
    profileSeriesName: s.optionalNullable(s.string()),
    studyName: s.optionalNullable(s.string()),
    studySource: s.optionalNullable(s.string()),
    isInVitro: s.optionalNullable(s.boolean()),
  },
  { additionalProperties: s.json() },
);
