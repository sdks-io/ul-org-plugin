import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Per-endpoint (aeid) assay-design annotations: assay/source/target/gene metadata. */
export type AssayAnnotationSummaryResponse = {
  /** Surrogate bigint row key for this materialized view (ROW_NUMBER) */
  id: number;
  /** invitrodb assay endpoint id (aeid) */
  aeid?: number | null;
  /** Name of the assay component endpoint (aeid) */
  assayComponentEndpointName?: string | null;
  /** Intended target family of the assay (e.g. nuclear receptor) */
  intendedTargetFamily?: string | null;
  /** Human-readable assay name */
  assayName?: string | null;
  /** Assay description text */
  assayDesc?: string | null;
  /** Assay readout timepoint in hours */
  timepointHr?: number | null;
  /** NCBI taxonomy id of the assay organism */
  ncbiTaxonId?: number | null;
  /** Source organism of the assay biological system */
  organism?: string | null;
  /** Tissue of origin for the assay system */
  tissue?: string | null;
  /** Cell format of the assay (e.g. cell line, primary cells, cell-free) */
  cellFormat?: string | null;
  /** Short name of the cell line or cell type used */
  cellShortName?: string | null;
  /** Assay source or vendor name (e.g. ATG, NVS, BSK) */
  assaySourceName?: string | null;
  /** Assay collections (lists) containing this endpoint (semicolon list) */
  assayListNames?: string | null;
  /** Official gene symbols for the assay targets (semicolon list) */
  officialSymbolCollapsed?: string | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assayAnnotationSummaryResponseSchema: Schema<AssayAnnotationSummaryResponse> =
  s.object<AssayAnnotationSummaryResponse>(
    {
      id: s.int(),
      aeid: s.optionalNullable(s.int()),
      assayComponentEndpointName: s.optionalNullable(s.string()),
      intendedTargetFamily: s.optionalNullable(s.string()),
      assayName: s.optionalNullable(s.string()),
      assayDesc: s.optionalNullable(s.string()),
      timepointHr: s.optionalNullable(s.float64()),
      ncbiTaxonId: s.optionalNullable(s.int()),
      organism: s.optionalNullable(s.string()),
      tissue: s.optionalNullable(s.string()),
      cellFormat: s.optionalNullable(s.string()),
      cellShortName: s.optionalNullable(s.string()),
      assaySourceName: s.optionalNullable(s.string()),
      assayListNames: s.optionalNullable(s.string()),
      officialSymbolCollapsed: s.optionalNullable(s.string()),
    },
    { additionalProperties: s.json() },
  );
