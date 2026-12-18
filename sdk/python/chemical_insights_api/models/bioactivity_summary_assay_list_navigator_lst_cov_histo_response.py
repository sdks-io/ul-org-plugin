from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivitySummaryAssayListNavigatorLstCovHistoResponse(SdkBaseModel):
    """Cipher assay-list coverage histogram projection: per-substance x assay-list screening coverage."""

    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    n_assay_endpoints_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTested")
    pct_screened: OptionalNullable[float] = Field(default=UNSET, alias="pctScreened")
    n_assay_endpoints_tested_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTestedSc")
    pct_screened_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctScreenedSc")
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class BioactivitySummaryAssayListNavigatorLstCovHistoResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    assay_list_name: NotRequired[str | None]
    n_assay_endpoints_in_list: NotRequired[int | None]
    n_assay_endpoints_tested: NotRequired[int | None]
    pct_screened: NotRequired[float | None]
    n_assay_endpoints_tested_sc: NotRequired[int | None]
    pct_screened_sc: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
