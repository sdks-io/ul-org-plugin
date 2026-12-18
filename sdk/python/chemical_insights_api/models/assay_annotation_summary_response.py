from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class AssayAnnotationSummaryResponse(SdkBaseModel):
    """Per-endpoint (aeid) assay-design annotations: assay/source/target/gene metadata."""

    id: int
    """Surrogate bigint row key for this materialized view (ROW_NUMBER)"""

    aeid: OptionalNullable[int] = UNSET
    """invitrodb assay endpoint id (aeid)"""

    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    """Name of the assay component endpoint (aeid)"""

    intended_target_family: OptionalNullable[str] = Field(default=UNSET, alias="intendedTargetFamily")
    """Intended target family of the assay (e.g. nuclear receptor)"""

    assay_name: OptionalNullable[str] = Field(default=UNSET, alias="assayName")
    """Human-readable assay name"""

    assay_desc: OptionalNullable[str] = Field(default=UNSET, alias="assayDesc")
    """Assay description text"""

    timepoint_hr: OptionalNullable[float] = Field(default=UNSET, alias="timepointHr")
    """Assay readout timepoint in hours"""

    ncbi_taxon_id: OptionalNullable[int] = Field(default=UNSET, alias="ncbiTaxonId")
    """NCBI taxonomy id of the assay organism"""

    organism: OptionalNullable[str] = UNSET
    """Source organism of the assay biological system"""

    tissue: OptionalNullable[str] = UNSET
    """Tissue of origin for the assay system"""

    cell_format: OptionalNullable[str] = Field(default=UNSET, alias="cellFormat")
    """Cell format of the assay (e.g. cell line, primary cells, cell-free)"""

    cell_short_name: OptionalNullable[str] = Field(default=UNSET, alias="cellShortName")
    """Short name of the cell line or cell type used"""

    assay_source_name: OptionalNullable[str] = Field(default=UNSET, alias="assaySourceName")
    """Assay source or vendor name (e.g. ATG, NVS, BSK)"""

    assay_list_names: OptionalNullable[str] = Field(default=UNSET, alias="assayListNames")
    """Assay collections (lists) containing this endpoint (semicolon list)"""

    official_symbol_collapsed: OptionalNullable[str] = Field(default=UNSET, alias="officialSymbolCollapsed")
    """Official gene symbols for the assay targets (semicolon list)"""


class AssayAnnotationSummaryResponseDict(TypedDict):
    id: int
    aeid: NotRequired[int | None]
    assay_component_endpoint_name: NotRequired[str | None]
    intended_target_family: NotRequired[str | None]
    assay_name: NotRequired[str | None]
    assay_desc: NotRequired[str | None]
    timepoint_hr: NotRequired[float | None]
    ncbi_taxon_id: NotRequired[int | None]
    organism: NotRequired[str | None]
    tissue: NotRequired[str | None]
    cell_format: NotRequired[str | None]
    cell_short_name: NotRequired[str | None]
    assay_source_name: NotRequired[str | None]
    assay_list_names: NotRequired[str | None]
    official_symbol_collapsed: NotRequired[str | None]
