import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  assessmentCancerPotencyInVivoSchema,
  type AssessmentCancerPotencyInVivo,
} from "./assessment-cancer-potency-in-vivo.js";

/**
 * Cancer potency assessment record with its derived in vivo summary records for the cancer potency
 * projection
 */
export type AssessmentCancerPotency = {
  /** Autoincrement unique record identifier column */
  id: number;
  /** Database version */
  dataVersion: string;
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** DSSTox generic substance ID */
  dtxsid: string;
  /** Originator of source data */
  source?: string | null;
  /** Originator subgroup of source data */
  subSource?: string | null;
  /** Assessment value name full */
  assessmentValueNameFull?: string | null;
  /** Effect level type */
  assessmentValueNameAbbreviated?: string | null;
  /** Effect level subtype */
  assessmentValueDetails?: string | null;
  /** Adjustment applied to the assessment value name */
  assessmentValueNameAdjustment?: string | null;
  /** Category of the assessment value name */
  assessmentValueNameCategory?: string | null;
  /** Assessment value type */
  assessmentValueType?: string | null;
  /** Numeric value of the record, corresponding to the toxval_type */
  assessmentValue?: number | null;
  /** Units of the numeric value */
  assessmentUnits?: string | null;
  /** Study category based on exposure duration */
  studyType?: string | null;
  /** Numeric length of exposure duration */
  durationValue?: number | null;
  /** Units of the numeric exposure duration */
  durationUnits?: string | null;
  /** Exposure duration expressed in days */
  durationDays?: number | null;
  /** Exposure route to the test chemical */
  exposureRoute?: string | null;
  /** Test chemical vehicle */
  media?: string | null;
  /** A group of records within a source that are from the same study */
  studyGroup?: string | null;
  /** Long form of the reference */
  citation?: string | null;
  /** Report year */
  reportYear?: string | null;
  /** Autoincremented database identifier for the cancer potency assessment record */
  tamdbId?: number | null;
  /** URL for the source */
  sourceUrl?: string | null;
  /** URL for the subsource */
  subsourceUrl?: string | null;
  /** Clowder document link */
  storedSourceRecord?: string | null;
  /** Population */
  population?: string | null;
  /** Total uncertainty factor */
  totalUncertaintyFactor?: string | null;
  /** Related tamdb_id from cancer assessment used to derive in vivo records */
  tamdbIdC?: number | null;
  /**
   * Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is
   * null).
   */
  inVivo?: AssessmentCancerPotencyInVivo[] | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentCancerPotencySchema: Schema<AssessmentCancerPotency> =
  s.object<AssessmentCancerPotency>(
    {
      id: s.int(),
      dataVersion: s.string(),
      cichemId: s.string(),
      dtxsid: s.string(),
      source: s.optionalNullable(s.string()),
      subSource: s.optionalNullable(s.string()),
      assessmentValueNameFull: s.optionalNullable(s.string()),
      assessmentValueNameAbbreviated: s.optionalNullable(s.string()),
      assessmentValueDetails: s.optionalNullable(s.string()),
      assessmentValueNameAdjustment: s.optionalNullable(s.string()),
      assessmentValueNameCategory: s.optionalNullable(s.string()),
      assessmentValueType: s.optionalNullable(s.string()),
      assessmentValue: s.optionalNullable(s.float64()),
      assessmentUnits: s.optionalNullable(s.string()),
      studyType: s.optionalNullable(s.string()),
      durationValue: s.optionalNullable(s.float64()),
      durationUnits: s.optionalNullable(s.string()),
      durationDays: s.optionalNullable(s.float64()),
      exposureRoute: s.optionalNullable(s.string()),
      media: s.optionalNullable(s.string()),
      studyGroup: s.optionalNullable(s.string()),
      citation: s.optionalNullable(s.string()),
      reportYear: s.optionalNullable(s.string()),
      tamdbId: s.optionalNullable(s.int()),
      sourceUrl: s.optionalNullable(s.string()),
      subsourceUrl: s.optionalNullable(s.string()),
      storedSourceRecord: s.optionalNullable(s.string()),
      population: s.optionalNullable(s.string()),
      totalUncertaintyFactor: s.optionalNullable(s.string()),
      tamdbIdC: s.optionalNullable(s.int()),
      inVivo: s.optionalNullable(s.array(s.lazy(() => assessmentCancerPotencyInVivoSchema))),
    },
    { additionalProperties: s.json() },
  );
