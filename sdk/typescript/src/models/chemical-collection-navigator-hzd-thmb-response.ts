import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * Hazard thumbnail data-domain summary collection (cipher-hzd-thmb projection). Chemical
 * collections summarizing the chemical coverage in each data domain (i.e. exposure, toxicokinetics,
 * hazard, risk).
 */
export type ChemicalCollectionNavigatorHzdThmbResponse = {
  /** Database primary key for the data-domain summary collection */
  id: number;
  /** Collection identifier stored in the collection_id column */
  collectionId?: number | null;
  /** Collection weight (higher weight = higher priority) */
  weight?: number | null;
  /** Collection description */
  description?: string | null;
  /** Number of chemicals in collection */
  chemicalCount?: number | null;
  /** Short name for collection */
  name?: string | null;
  /**
   * Subdomain within the larger data domain; same value as subdomain, retained for backward
   * compatibility
   */
  subgroup?: string | null;
  /**
   * Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard
   * information)
   */
  subdomain?: string | null;
  /** Number of chemicals in the subdomain */
  subdomainCount?: number | null;
  /** Number of chemicals in the full data domain */
  totalCount?: number | null;
  /** Projection discriminator identifying this response variant @default "cipher-hzd-thmb" */
  projection?: "cipher-hzd-thmb";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const chemicalCollectionNavigatorHzdThmbResponseSchema: Schema<ChemicalCollectionNavigatorHzdThmbResponse> =
  s.object<ChemicalCollectionNavigatorHzdThmbResponse>(
    {
      id: s.int(),
      collectionId: s.optionalNullable(s.int()),
      weight: s.optionalNullable(s.float64()),
      description: s.optionalNullable(s.string()),
      chemicalCount: s.optionalNullable(s.int()),
      name: s.optionalNullable(s.string()),
      subgroup: s.optionalNullable(s.string()),
      subdomain: s.optionalNullable(s.string()),
      subdomainCount: s.optionalNullable(s.int()),
      totalCount: s.optionalNullable(s.int()),
      projection: s.defaulted(s.literal("cipher-hzd-thmb"), "cipher-hzd-thmb"),
    },
    { additionalProperties: s.json() },
  );
