from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivitySummaryNavigatorTaExecSumResponse(SdkBaseModel):
    """Cipher targeted-assay executive summary projection: compact per-substance mc/sc endpoint counts and
    percentages."""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    n_assay_endpoints_active: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActive")
    """Count of mc endpoints active for the chemical (in the collection)"""

    n_assay_endpoints_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTested")
    """Count of mc endpoints tested for the chemical (in the collection)"""

    pct_assay_endpoints_active: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActive")
    """Percent of tested mc endpoints active: active/tested x 100"""

    n_assay_endpoints_active_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsActiveSc")
    """Count of sc endpoints active for the chemical (in the collection)"""

    n_assay_endpoints_tested_sc: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsTestedSc")
    """Count of sc endpoints tested for the chemical (in the collection)"""

    pct_assay_endpoints_active_sc: OptionalNullable[float] = Field(default=UNSET, alias="pctAssayEndpointsActiveSc")
    """Percent of tested sc endpoints active: active/tested x 100"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date the source data were exported from invitrodb/HTTK"""

    data_version: str = Field(alias="dataVersion")
    """Version tag of the served data snapshot"""


class BioactivitySummaryNavigatorTaExecSumResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    n_assay_endpoints_active: NotRequired[int | None]
    n_assay_endpoints_tested: NotRequired[int | None]
    pct_assay_endpoints_active: NotRequired[float | None]
    n_assay_endpoints_active_sc: NotRequired[int | None]
    n_assay_endpoints_tested_sc: NotRequired[int | None]
    pct_assay_endpoints_active_sc: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
