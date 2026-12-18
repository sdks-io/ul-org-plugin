import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** EPA CDR Industrial use data */
export type CdrIndustrialDataResponse = {
  /** Table primary key */
  id: number;
  /** Chemical Insights Registry of Chemicals Identifier */
  cichemId: string;
  /** EPA DSSTox Substance Identifier */
  dtxsid: string;
  /** Chemical name as reported in source */
  reportedChemicalName?: string | null;
  /** Chemical identifier as reported in source */
  reportedChemicalId?: string | null;
  /** NAICS code associated with chemical use in industrial processing, as reported in EPA CDR */
  naics?: string | null;
  /** EPA Facility Registry Service Identifier */
  epaFacilityRegistryId?: string | null;
  /** Facility address part 1 */
  siteAddressLine1?: string | null;
  /** Facility address part 2 */
  siteAddressLine2?: string | null;
  /** Facility city */
  siteCity?: string | null;
  /** Facility county or parish */
  siteCountyParish?: string | null;
  /** Facility state */
  siteState?: string | null;
  /** Facility postal code */
  sitePostalCode?: string | null;
  /** Date exported from database */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** Short category name */
  shortCategory?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const cdrIndustrialDataResponseSchema: Schema<CdrIndustrialDataResponse> =
  s.object<CdrIndustrialDataResponse>(
    {
      id: s.int(),
      cichemId: s.string(),
      dtxsid: s.string(),
      reportedChemicalName: s.optionalNullable(s.string()),
      reportedChemicalId: s.optionalNullable(s.string()),
      naics: s.optionalNullable(s.string()),
      epaFacilityRegistryId: s.optionalNullable(s.string()),
      siteAddressLine1: s.optionalNullable(s.string()),
      siteAddressLine2: s.optionalNullable(s.string()),
      siteCity: s.optionalNullable(s.string()),
      siteCountyParish: s.optionalNullable(s.string()),
      siteState: s.optionalNullable(s.string()),
      sitePostalCode: s.optionalNullable(s.string()),
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      shortCategory: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
