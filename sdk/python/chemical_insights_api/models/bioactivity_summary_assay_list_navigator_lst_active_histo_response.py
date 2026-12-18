from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivitySummaryAssayListNavigatorLstActiveHistoResponse(SdkBaseModel):
    """Cipher assay-list active endpoint histogram projection: per-substance x assay-list tested/active counts and
    percent active (mc + sc)."""

    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    n_assay_endpoints_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTested")
    n_assay_endpoints_active: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActive")
    pct_assay_endpoints_active: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActive")
    n_assay_endpoints_tested_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTestedSc")
    n_assay_endpoints_active_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActiveSc")
    pct_assay_endpoints_active_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActiveSc")
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class BioactivitySummaryAssayListNavigatorLstActiveHistoResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    assay_list_name: NotRequired[str | None]
    n_assay_endpoints_tested: NotRequired[int | None]
    n_assay_endpoints_active: NotRequired[int | None]
    pct_assay_endpoints_active: NotRequired[float | None]
    n_assay_endpoints_tested_sc: NotRequired[int | None]
    n_assay_endpoints_active_sc: NotRequired[int | None]
    pct_assay_endpoints_active_sc: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
