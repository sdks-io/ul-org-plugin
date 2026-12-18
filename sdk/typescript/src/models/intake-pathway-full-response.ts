import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Predicted exposure pathway probabilities from the SEEM framework for chemicals */
export type IntakePathwayFullResponse = {
  /** Table primary key */
  id: number;
  /** EPA DSSTox Substance Identifier */
  dtxsid: string;
  /** Chemical Insights Chemical Identifier */
  cichemId: string;
  /** Probability of dietary pathway from SEEM framework */
  probabilityDietary?: string | null;
  /** Probability of residential/consumer pathway from SEEM framework */
  probabilityResidential?: string | null;
  /** Probability of far field pesticide pathway from SEEM framework */
  probabilityFfpesticide?: string | null;
  /** Probability of industrial pathway from SEEM framework */
  probabilityIndustrial?: string | null;
  /** Publication associated with prediction */
  reference?: string | null;
  /** DOI of publication */
  doi?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const intakePathwayFullResponseSchema: Schema<IntakePathwayFullResponse> =
  s.object<IntakePathwayFullResponse>(
    {
      id: s.int(),
      dtxsid: s.string(),
      cichemId: s.string(),
      probabilityDietary: s.optionalNullable(s.string()),
      probabilityResidential: s.optionalNullable(s.string()),
      probabilityFfpesticide: s.optionalNullable(s.string()),
      probabilityIndustrial: s.optionalNullable(s.string()),
      reference: s.optionalNullable(s.string()),
      doi: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
    },
    { additionalProperties: s.json() },
  );
