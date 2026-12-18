import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** HTPP feature detail response */
export type HtppFeatureDetailResponse = {
  id: number;
  htppFeatureId?: number | null;
  profileSeriesId?: number | null;
  profileStudyId?: number | null;
  profileChemSampleId?: number | null;
  cichemId: string;
  spid?: string | null;
  species?: string | null;
  cellType?: string | null;
  isDisplayed?: boolean | null;
  featureTitle?: string | null;
  catName?: string | null;
  htppChannel?: string | null;
  htppModule?: string | null;
  htppCompartment?: string | null;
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
  featureName?: string | null;
  featureIdnum?: number | null;
  catDesc?: string | null;
  channelTitle?: string | null;
  channelColor?: string | null;
  moduleTitle?: string | null;
  compartmentDesc?: string | null;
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

export const htppFeatureDetailResponseSchema: Schema<HtppFeatureDetailResponse> =
  s.object<HtppFeatureDetailResponse>(
    {
      id: s.int(),
      htppFeatureId: s.optionalNullable(s.int()),
      profileSeriesId: s.optionalNullable(s.int()),
      profileStudyId: s.optionalNullable(s.int()),
      profileChemSampleId: s.optionalNullable(s.int()),
      cichemId: s.string(),
      spid: s.optionalNullable(s.string()),
      species: s.optionalNullable(s.string()),
      cellType: s.optionalNullable(s.string()),
      isDisplayed: s.optionalNullable(s.boolean()),
      featureTitle: s.optionalNullable(s.string()),
      catName: s.optionalNullable(s.string()),
      htppChannel: s.optionalNullable(s.string()),
      htppModule: s.optionalNullable(s.string()),
      htppCompartment: s.optionalNullable(s.string()),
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
      featureName: s.optionalNullable(s.string()),
      featureIdnum: s.optionalNullable(s.int()),
      catDesc: s.optionalNullable(s.string()),
      channelTitle: s.optionalNullable(s.string()),
      channelColor: s.optionalNullable(s.string()),
      moduleTitle: s.optionalNullable(s.string()),
      compartmentDesc: s.optionalNullable(s.string()),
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
