from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class McSummaryAssayListResponse(SdkBaseModel):
    """Per-substance x assay-list mc summary: tested/active counts, % active, % screened, AC50 range/median."""

    id: int
    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    assay_list_id: OptionalNullable[int] = Field(default=UNSET, alias="assayListId")
    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    n_assay_endpoints_active: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActive")
    n_assay_endpoints_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTested")
    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    pct_assay_endpoints_active: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActive")
    pct_screened: OptionalNullable[float] = Field(default=UNSET, alias="pctScreened")
    min_ac50_active: OptionalNullable[float] = Field(default=UNSET, alias="minAc50Active")
    max_ac50_active: OptionalNullable[float] = Field(default=UNSET, alias="maxAc50Active")
    range_ac50: OptionalNullable[str] = Field(default=UNSET, alias="rangeAc50")
    median_ac50: OptionalNullable[float] = Field(default=UNSET, alias="medianAc50")
    representative_quality: OptionalNullable[str] = Field(default=UNSET, alias="representativeQuality")
    t0: OptionalNullable[str] = UNSET
    t4: OptionalNullable[str] = UNSET
    stability_over_time: OptionalNullable[str] = Field(default=UNSET, alias="stabilityOverTime")
    annotation: OptionalNullable[str] = UNSET
    flags: OptionalNullable[str] = UNSET
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class McSummaryAssayListResponseDict(TypedDict):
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
    representative_quality: NotRequired[str | None]
    t0: NotRequired[str | None]
    t4: NotRequired[str | None]
    stability_over_time: NotRequired[str | None]
    annotation: NotRequired[str | None]
    flags: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
