import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTTR signature detail response */
export type HttrSignatureDetailResponse = {
  id: number;
  httrSignatureId?: number | null;
  profileSeriesId?: number | null;
  profileStudyId?: number | null;
  profileChemSampleId?: number | null;
  cichemId: string;
  spid?: string | null;
  species?: string | null;
  cellType?: string | null;
  isDisplayed?: boolean | null;
  sigName?: string | null;
  target?: string | null;
  hitcall?: number | null;
  fitMethod?: string | null;
  topOverCutoff?: number | null;
  bmd?: number | null;
  bmdl?: number | null;
  bmdu?: number | null;
  bmr?: number | null;
  ac50?: number | null;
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
  sigDesc?: string | null;
  sigSource?: string | null;
  subSource?: string | null;
  isDirected?: boolean | null;
  isRef?: boolean | null;
  pgId?: string | null;
  blockId?: string | null;
  isEnvSample?: boolean | null;
  isMixture?: boolean | null;
  solvent?: string | null;
  studyName?: string | null;
  studyTitle?: string | null;
  studySource?: string | null;
  isInVitro?: boolean | null;
  exportDate: Date;
  dataVersion: string;
  /** @default "detail" */
  projection?: "detail";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const httrSignatureDetailResponseSchema: Schema<HttrSignatureDetailResponse> =
  s.object<HttrSignatureDetailResponse>(
    {
      id: s.int(),
      httrSignatureId: s.optionalNullable(s.int()),
      profileSeriesId: s.optionalNullable(s.int()),
      profileStudyId: s.optionalNullable(s.int()),
      profileChemSampleId: s.optionalNullable(s.int()),
      cichemId: s.string(),
      spid: s.optionalNullable(s.string()),
      species: s.optionalNullable(s.string()),
      cellType: s.optionalNullable(s.string()),
      isDisplayed: s.optionalNullable(s.boolean()),
      sigName: s.optionalNullable(s.string()),
      target: s.optionalNullable(s.string()),
      hitcall: s.optionalNullable(s.float64()),
      fitMethod: s.optionalNullable(s.string()),
      topOverCutoff: s.optionalNullable(s.float64()),
      bmd: s.optionalNullable(s.float64()),
      bmdl: s.optionalNullable(s.float64()),
      bmdu: s.optionalNullable(s.float64()),
      bmr: s.optionalNullable(s.float64()),
      ac50: s.optionalNullable(s.float64()),
      seriesName: s.optionalNullable(s.string()),
      profileSeriesName: s.optionalNullable(s.string()),
      trtCond: s.optionalNullable(s.string()),
      expLower: s.optionalNullable(s.float64()),
      expUpper: s.optionalNullable(s.float64()),
      expUnit: s.optionalNullable(s.string()),
      expN: s.optionalNullable(s.int()),
      expAll: s.optional(s.unknown()),
      ctrlType: s.optionalNullable(s.string()),
      sigDesc: s.optionalNullable(s.string()),
      sigSource: s.optionalNullable(s.string()),
      subSource: s.optionalNullable(s.string()),
      isDirected: s.optionalNullable(s.boolean()),
      isRef: s.optionalNullable(s.boolean()),
      pgId: s.optionalNullable(s.string()),
      blockId: s.optionalNullable(s.string()),
      isEnvSample: s.optionalNullable(s.boolean()),
      isMixture: s.optionalNullable(s.boolean()),
      solvent: s.optionalNullable(s.string()),
      studyName: s.optionalNullable(s.string()),
      studyTitle: s.optionalNullable(s.string()),
      studySource: s.optionalNullable(s.string()),
      isInVitro: s.optionalNullable(s.boolean()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      projection: s.defaulted(s.literal("detail"), "detail"),
    },
    { additionalProperties: s.json() },
  );
