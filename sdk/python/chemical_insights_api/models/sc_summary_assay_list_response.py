from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ScSummaryAssayListResponse(SdkBaseModel):
    """Per-substance x assay-list sc summary: tested/active counts, % active, % screened."""

    id: int
    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    assay_list_id: OptionalNullable[int] = Field(default=UNSET, alias="assayListId")
    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    n_assay_endpoints_active_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActiveSc")
    n_assay_endpoints_tested_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTestedSc")
    pct_assay_endpoints_active_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActiveSc")
    pct_screened_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctScreenedSc")
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class ScSummaryAssayListResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    assay_list_id: NotRequired[int | None]
    assay_list_name: NotRequired[str | None]
    n_assay_endpoints_in_list: NotRequired[int | None]
    n_assay_endpoints_active_sc: NotRequired[int | None]
    n_assay_endpoints_tested_sc: NotRequired[int | None]
    pct_assay_endpoints_active_sc: NotRequired[float | None]
    pct_screened_sc: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
