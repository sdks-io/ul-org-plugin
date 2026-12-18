import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Representative mc sample per (aeid, substance): consensus active/inactive, single row. */
export type McRepresentativeSampleResponse = {
  id: number;
  cichemId: string;
  dsstoxSubstanceId?: string | null;
  aeid?: number | null;
  assayComponentEndpointName?: string | null;
  modl?: string | null;
  hitc?: number | null;
  actc?: boolean | null;
  fitc?: number | null;
  fitcOrdr?: number | null;
  coff?: number | null;
  actp?: number | null;
  modelType?: number | null;
  bmad?: number | null;
  maxMed?: number | null;
  scaledTop?: number | null;
  highConfActive?: boolean | null;
  a?: number | null;
  ac10?: number | null;
  ac1Sd?: number | null;
  ac20?: number | null;
  ac5?: number | null;
  ac50?: number | null;
  ac50Loss?: number | null;
  acc?: number | null;
  b?: number | null;
  bmd?: number | null;
  bmdl?: number | null;
  bmdu?: number | null;
  bmr?: number | null;
  caikwt?: number | null;
  er?: number | null;
  ga?: number | null;
  hitcall?: number | null;
  la?: number | null;
  loec?: number | null;
  mll?: number | null;
  p?: number | null;
  q?: number | null;
  rmse?: number | null;
  top?: number | null;
  topOverCutoff?: number | null;
  tp?: number | null;
  flag?: string | null;
  nflg?: number | null;
  cytotoxMedianUm?: number | null;
  cytotoxLowerBoundUm?: number | null;
  aedAc50Sumcl50?: number | null;
  aedAc50Sumcl95?: number | null;
  aedAccSumcl50?: number | null;
  aedAccSumcl95?: number | null;
  aedBmdSumcl50?: number | null;
  aedBmdSumcl95?: number | null;
  aedValUnit?: string | null;
  httkModel?: string | null;
  invitrodbVersion?: string | null;
  httkVersion?: string | null;
  cytotoxLowerCss50?: number | null;
  cytotoxMedianCss50?: number | null;
  cytotoxLowerCss95?: number | null;
  cytotoxMedianCss95?: number | null;
  cytotoxMedianRaw?: number | null;
  cytotoxMad?: number | null;
  globalMad?: number | null;
  cytotoxMedianLog?: number | null;
  cytotoxNtested?: number | null;
  cytotoxNhit?: number | null;
  cytotoxLowerBoundLog?: number | null;
  chid?: number | null;
  spid?: string | null;
  m5Id?: number | null;
  m4Id?: number | null;
  exportDate: Date;
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const mcRepresentativeSampleResponseSchema: Schema<McRepresentativeSampleResponse> =
  s.object<McRepresentativeSampleResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dsstoxSubstanceId: s.optionalNullable(s.string()),
      aeid: s.optionalNullable(s.int()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      modl: s.optionalNullable(s.string()),
      hitc: s.optionalNullable(s.float64()),
      actc: s.optionalNullable(s.boolean()),
      fitc: s.optionalNullable(s.int()),
      fitcOrdr: s.optionalNullable(s.int()),
      coff: s.optionalNullable(s.float64()),
      actp: s.optionalNullable(s.float64()),
      modelType: s.optionalNullable(s.int()),
      bmad: s.optionalNullable(s.float64()),
      maxMed: s.optionalNullable(s.float64()),
      scaledTop: s.optionalNullable(s.float64()),
      highConfActive: s.optionalNullable(s.boolean()),
      a: s.optionalNullable(s.float64()),
      ac10: s.optionalNullable(s.float64()),
      ac1Sd: s.optionalNullable(s.float64()),
      ac20: s.optionalNullable(s.float64()),
      ac5: s.optionalNullable(s.float64()),
      ac50: s.optionalNullable(s.float64()),
      ac50Loss: s.optionalNullable(s.float64()),
      acc: s.optionalNullable(s.float64()),
      b: s.optionalNullable(s.float64()),
      bmd: s.optionalNullable(s.float64()),
      bmdl: s.optionalNullable(s.float64()),
      bmdu: s.optionalNullable(s.float64()),
      bmr: s.optionalNullable(s.float64()),
      caikwt: s.optionalNullable(s.float64()),
      er: s.optionalNullable(s.float64()),
      ga: s.optionalNullable(s.float64()),
      hitcall: s.optionalNullable(s.float64()),
      la: s.optionalNullable(s.float64()),
      loec: s.optionalNullable(s.float64()),
      mll: s.optionalNullable(s.float64()),
      p: s.optionalNullable(s.float64()),
      q: s.optionalNullable(s.float64()),
      rmse: s.optionalNullable(s.float64()),
      top: s.optionalNullable(s.float64()),
      topOverCutoff: s.optionalNullable(s.float64()),
      tp: s.optionalNullable(s.float64()),
      flag: s.optionalNullable(s.string()),
      nflg: s.optionalNullable(s.int()),
      cytotoxMedianUm: s.optionalNullable(s.float64()),
      cytotoxLowerBoundUm: s.optionalNullable(s.float64()),
      aedAc50Sumcl50: s.optionalNullable(s.float64()),
      aedAc50Sumcl95: s.optionalNullable(s.float64()),
      aedAccSumcl50: s.optionalNullable(s.float64()),
      aedAccSumcl95: s.optionalNullable(s.float64()),
      aedBmdSumcl50: s.optionalNullable(s.float64()),
      aedBmdSumcl95: s.optionalNullable(s.float64()),
      aedValUnit: s.optionalNullable(s.string()),
      httkModel: s.optionalNullable(s.string()),
      invitrodbVersion: s.optionalNullable(s.string()),
      httkVersion: s.optionalNullable(s.string()),
      cytotoxLowerCss50: s.optionalNullable(s.float64()),
      cytotoxMedianCss50: s.optionalNullable(s.float64()),
      cytotoxLowerCss95: s.optionalNullable(s.float64()),
      cytotoxMedianCss95: s.optionalNullable(s.float64()),
      cytotoxMedianRaw: s.optionalNullable(s.float64()),
      cytotoxMad: s.optionalNullable(s.float64()),
      globalMad: s.optionalNullable(s.float64()),
      cytotoxMedianLog: s.optionalNullable(s.float64()),
      cytotoxNtested: s.optionalNullable(s.float64()),
      cytotoxNhit: s.optionalNullable(s.float64()),
      cytotoxLowerBoundLog: s.optionalNullable(s.float64()),
      chid: s.optionalNullable(s.int()),
      spid: s.optionalNullable(s.string()),
      m5Id: s.optionalNullable(s.int()),
      m4Id: s.optionalNullable(s.int()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      _keysMap: {
        ac1Sd: "ac1sd",
        m5Id: "m5id",
        m4Id: "m4id",
      },
    },
    { additionalProperties: s.json() },
  );
