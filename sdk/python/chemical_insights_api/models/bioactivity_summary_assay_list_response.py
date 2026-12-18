from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivitySummaryAssayListResponse(SdkBaseModel):
    """Per-substance x assay-list combined mc + sc summary (full outer join)."""

    id: int
    """Surrogate bigint row key for this materialized view (ROW_NUMBER)"""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    assay_list_id: OptionalNullable[int] = Field(default=UNSET, alias="assayListId")
    """invitrodb assay list (collection) id"""

    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    """Assay collection (list) name"""

    n_assay_endpoints_active: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActive")
    """Count of mc endpoints active for the chemical (in the collection)"""

    n_assay_endpoints_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTested")
    """Count of mc endpoints tested for the chemical (in the collection)"""

    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    """Number of assay endpoints defined in the collection"""

    pct_assay_endpoints_active: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActive")
    """Percent of tested mc endpoints active: active/tested x 100"""

    pct_screened: OptionalNullable[float] = Field(default=UNSET, alias="pctScreened")
    """Percent of collection endpoints screened (mc): tested/in_list x 100"""

    min_ac50_active: OptionalNullable[float] = Field(default=UNSET, alias="minAc50Active")
    """Minimum AC50 among active mc endpoints (uM)"""

    max_ac50_active: OptionalNullable[float] = Field(default=UNSET, alias="maxAc50Active")
    """Maximum AC50 among active mc endpoints (uM)"""

    range_ac50: OptionalNullable[str] = Field(default=UNSET, alias="rangeAc50")
    """AC50 range as text min - max at 2 significant figures (uM)"""

    median_ac50: OptionalNullable[float] = Field(default=UNSET, alias="medianAc50")
    """Median AC50 among active mc endpoints, 2 significant figures (uM)"""

    n_assay_endpoints_active_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActiveSc")
    """Count of sc endpoints active for the chemical (in the collection)"""

    n_assay_endpoints_tested_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTestedSc")
    """Count of sc endpoints tested for the chemical (in the collection)"""

    pct_assay_endpoints_active_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActiveSc")
    """Percent of tested sc endpoints active: active/tested x 100"""

    pct_screened_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctScreenedSc")
    """Percent of collection endpoints screened (sc): tested/in_list x 100"""

    representative_quality: OptionalNullable[str] = Field(default=UNSET, alias="representativeQuality")
    """Analytical QC call for the substance sample (pass or caution)"""

    t0: OptionalNullable[str] = UNSET
    """Analytical QC sample purity/stability grade at time 0"""

    t4: OptionalNullable[str] = UNSET
    """Analytical QC sample purity/stability grade at time 4"""

    stability_over_time: OptionalNullable[str] = Field(default=UNSET, alias="stabilityOverTime")
    """Analytical QC stability call comparing the t0 and t4 timepoints"""

    annotation: OptionalNullable[str] = UNSET
    """Free-text analytical QC annotation for the substance"""

    flags: OptionalNullable[str] = UNSET
    """Analytical QC flags for the substance sample"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date the source data were exported from invitrodb/HTTK"""

    data_version: str = Field(alias="dataVersion")
    """Version tag of the served data snapshot"""


class BioactivitySummaryAssayListResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    assay_list_id: NotRequired[int | None]
    assay_list_name: NotRequired[str | None]
    n_assay_endpoints_active: NotRequired[int | None]
    n_assay_endpoints_tested: NotRequired[int | None]
    n_assay_endpoints_in_list: NotRequired[int | None]
    pct_assay_endpoints_active: NotRequired[float | None]
    pct_screened: NotRequired[float | None]
    min_ac50_active: NotRequired[float | None]
    max_ac50_active: NotRequired[float | None]
    range_ac50: NotRequired[str | None]
    median_ac50: NotRequired[float | None]
    n_assay_endpoints_active_sc: NotRequired[int | None]
    n_assay_endpoints_tested_sc: NotRequired[int | None]
    pct_assay_endpoints_active_sc: NotRequired[float | None]
    pct_screened_sc: NotRequired[float | None]
    representative_quality: NotRequired[str | None]
    t0: NotRequired[str | None]
    t4: NotRequired[str | None]
    stability_over_time: NotRequired[str | None]
    annotation: NotRequired[str | None]
    flags: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
