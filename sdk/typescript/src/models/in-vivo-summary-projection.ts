import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

export const InVivoSummaryProjection = {
  Detail: "detail",
  CipherExecSummary: "cipher-exec-summary",
  InVivoHuman: "in-vivo-human",
  InVivoDoseResponse: "in-vivo-dose-response",
  InVivoEndocrineScreening: "in-vivo-endocrine-screening",
  InVivoMortalityResponse: "in-vivo-mortality-response",
} as const;
export type InVivoSummaryProjection =
  | (typeof InVivoSummaryProjection)[keyof typeof InVivoSummaryProjection]
  | (string & {});

export const inVivoSummaryProjectionSchema: EnumSchema<InVivoSummaryProjection> =
  s.enumOf<InVivoSummaryProjection>(InVivoSummaryProjection);
