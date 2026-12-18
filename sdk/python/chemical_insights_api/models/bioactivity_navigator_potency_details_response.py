from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivityNavigatorPotencyDetailsResponse(SdkBaseModel):
    """Compact potency-details navigator view of mv_bioactivity for a single CIChem: curve-fit potency, cytotoxicity,
    and assay annotation columns."""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    aeid: OptionalNullable[int] = UNSET
    """invitrodb assay endpoint id (aeid)"""

    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    """Name of the assay component endpoint (aeid)"""

    assay_list_names: OptionalNullable[str] = Field(default=UNSET, alias="assayListNames")
    """Assay collections (lists) containing this endpoint (semicolon list)"""

    m4id: OptionalNullable[int] = UNSET
    """invitrodb level-4 series id (m4id) for the multi-conc concentration-response series"""

    hitc: OptionalNullable[float] = UNSET
    """Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5"""

    coff: OptionalNullable[float] = UNSET
    """Efficacy cutoff in response units used to call activity (mc)"""

    max_med: OptionalNullable[float] = Field(default=UNSET, alias="maxMed")
    """Maximum median response observed across tested concentrations (mc)"""

    scaled_top: OptionalNullable[float] = Field(default=UNSET, alias="scaledTop")
    """Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)"""

    ac50: OptionalNullable[float] = UNSET
    """Half-maximal activity concentration, AC50 (uM)"""

    acc: OptionalNullable[float] = UNSET
    """Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)"""

    bmd: OptionalNullable[float] = UNSET
    """Benchmark dose concentration producing the benchmark response BMR (uM)"""

    bmr: OptionalNullable[float] = UNSET
    """Benchmark response level used to derive the BMD (response units)"""

    s2id: OptionalNullable[int] = UNSET
    """invitrodb single-conc level-2 (hitcall) series id (s2id)"""

    hitc_sc: OptionalNullable[float] = Field(default=UNSET, alias="hitcSc")
    """Single-conc hitcall (active/inactive) for the sc representative point"""

    coff_sc: OptionalNullable[float] = Field(default=UNSET, alias="coffSc")
    """Single-conc efficacy cutoff in response units"""

    max_med_sc: OptionalNullable[float] = Field(default=UNSET, alias="maxMedSc")
    """Maximum median response in the single-conc data"""

    conc_sc: OptionalNullable[float] = Field(default=UNSET, alias="concSc")
    """Single-conc test concentration for the sc representative point (uM)"""

    flag: OptionalNullable[str] = UNSET
    """invitrodb mc6 flag method ids raised on the fit (comma-separated list)"""

    nflg: OptionalNullable[int] = UNSET
    """Count of mc6 fit flags raised for the mc series"""

    fitc: OptionalNullable[int] = UNSET
    """tcpl fit category code describing the curve-fit outcome and shape"""

    representative_sample: OptionalNullable[bool] = Field(default=UNSET, alias="representativeSample")
    """True when this row is the representative mc sample for the aeid/substance"""

    high_conf_active: OptionalNullable[bool] = Field(default=UNSET, alias="highConfActive")
    """High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36"""

    cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianUm")
    """Cytotoxicity burst median concentration (uM)"""

    cytotox_lower_bound_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundUm")
    """Lower bound of the cytotoxicity burst concentration (uM)"""

    organism: OptionalNullable[str] = UNSET
    """Source organism of the assay biological system"""

    tissue: OptionalNullable[str] = UNSET
    """Tissue of origin for the assay system"""

    cell_format: OptionalNullable[str] = Field(default=UNSET, alias="cellFormat")
    """Cell format of the assay (e.g. cell line, primary cells, cell-free)"""

    cell_short_name: OptionalNullable[str] = Field(default=UNSET, alias="cellShortName")
    """Short name of the cell line or cell type used"""

    intended_target_family: OptionalNullable[str] = Field(default=UNSET, alias="intendedTargetFamily")
    """Intended target family of the assay (e.g. nuclear receptor)"""

    official_symbol_collapsed: OptionalNullable[str] = Field(default=UNSET, alias="officialSymbolCollapsed")
    """Official gene symbols for the assay targets (semicolon list)"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date the source data were exported from invitrodb/HTTK"""

    data_version: str = Field(alias="dataVersion")
    """Version tag of the served data snapshot"""


class BioactivityNavigatorPotencyDetailsResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    aeid: NotRequired[int | None]
    assay_component_endpoint_name: NotRequired[str | None]
    assay_list_names: NotRequired[str | None]
    m4id: NotRequired[int | None]
    hitc: NotRequired[float | None]
    coff: NotRequired[float | None]
    max_med: NotRequired[float | None]
    scaled_top: NotRequired[float | None]
    ac50: NotRequired[float | None]
    acc: NotRequired[float | None]
    bmd: NotRequired[float | None]
    bmr: NotRequired[float | None]
    s2id: NotRequired[int | None]
    hitc_sc: NotRequired[float | None]
    coff_sc: NotRequired[float | None]
    max_med_sc: NotRequired[float | None]
    conc_sc: NotRequired[float | None]
    flag: NotRequired[str | None]
    nflg: NotRequired[int | None]
    fitc: NotRequired[int | None]
    representative_sample: NotRequired[bool | None]
    high_conf_active: NotRequired[bool | None]
    cytotox_median_um: NotRequired[float | None]
    cytotox_lower_bound_um: NotRequired[float | None]
    organism: NotRequired[str | None]
    tissue: NotRequired[str | None]
    cell_format: NotRequired[str | None]
    cell_short_name: NotRequired[str | None]
    intended_target_family: NotRequired[str | None]
    official_symbol_collapsed: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
