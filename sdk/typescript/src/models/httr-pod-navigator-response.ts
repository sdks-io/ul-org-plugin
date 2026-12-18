import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTTR POD navigator response */
export type HttrPodNavigatorResponse = {
  id: number;
  profileSeriesId?: number | null;
  profileMetricId?: number | null;
  profileStudyId?: number | null;
  profileChemSampleId?: number | null;
  cichemId: string;
  studyType?: string | null;
  species?: string | null;
  cellType?: string | null;
  isDisplayed?: boolean | null;
  pod?: number | null;
  isActive?: boolean | null;
  metricName?: string | null;
  metricTitle?: string | null;
  seriesName?: string | null;
  profileSeriesName?: string | null;
  trtCond?: string | null;
  expLower?: number | null;
  expUpper?: number | null;
  expUnit?: string | null;
  expN?: number | null;
  /** Exposure values as JSON; structure varies by source */
  expAll?: unknown;
  ctrlType?: string | null;
  isRef?: boolean | null;
  pgId?: string | null;
  blockId?: string | null;
  isEnvSample?: boolean | null;
  isMixture?: boolean | null;
  spid?: string | null;
  solvent?: string | null;
  studyName?: string | null;
  studyTitle?: string | null;
  studySource?: string | null;
  nActiveSigs?: number | null;
  /** Additional point-of-departure derivation details */
  podExt?: unknown;
  /** Data dictionary for the extra fields in podExt */
  metricDict?: unknown;
  /** @default "cipher-httr-pod" */
  projection?: "cipher-httr-pod";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httrPodNavigatorResponseSchema: Schema<HttrPodNavigatorResponse> =
  s.object<HttrPodNavigatorResponse>(
    {
      id: s.int(),
      profileSeriesId: s.optionalNullable(s.int()),
      profileMetricId: s.optionalNullable(s.int()),
      profileStudyId: s.optionalNullable(s.int()),
      profileChemSampleId: s.optionalNullable(s.int()),
      cichemId: s.string(),
      studyType: s.optionalNullable(s.string()),
      species: s.optionalNullable(s.string()),
      cellType: s.optionalNullable(s.string()),
      isDisplayed: s.optionalNullable(s.boolean()),
      pod: s.optionalNullable(s.float64()),
      isActive: s.optionalNullable(s.boolean()),
      metricName: s.optionalNullable(s.string()),
      metricTitle: s.optionalNullable(s.string()),
      seriesName: s.optionalNullable(s.string()),
      profileSeriesName: s.optionalNullable(s.string()),
      trtCond: s.optionalNullable(s.string()),
      expLower: s.optionalNullable(s.float64()),
      expUpper: s.optionalNullable(s.float64()),
      expUnit: s.optionalNullable(s.string()),
      expN: s.optionalNullable(s.int()),
      expAll: s.optional(s.unknown()),
      ctrlType: s.optionalNullable(s.string()),
      isRef: s.optionalNullable(s.boolean()),
      pgId: s.optionalNullable(s.string()),
      blockId: s.optionalNullable(s.string()),
      isEnvSample: s.optionalNullable(s.boolean()),
      isMixture: s.optionalNullable(s.boolean()),
      spid: s.optionalNullable(s.string()),
      solvent: s.optionalNullable(s.string()),
      studyName: s.optionalNullable(s.string()),
      studyTitle: s.optionalNullable(s.string()),
      studySource: s.optionalNullable(s.string()),
      nActiveSigs: s.optionalNullable(s.int()),
      podExt: s.optional(s.unknown()),
      metricDict: s.optional(s.unknown()),
      projection: s.defaulted(s.literal("cipher-httr-pod"), "cipher-httr-pod"),
    },
    { additionalProperties: s.json() },
  );
