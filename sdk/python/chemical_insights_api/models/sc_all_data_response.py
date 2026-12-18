from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ScAllDataResponse(SdkBaseModel):
    """Single-concentration (sc) points joined to chemical/sample and endpoint; one row per sc1 point."""

    id: int
    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    aeid: OptionalNullable[int] = UNSET
    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    acid: OptionalNullable[int] = UNSET
    conc: OptionalNullable[float] = UNSET
    bval: OptionalNullable[float] = UNSET
    pval: OptionalNullable[float] = UNSET
    resp: OptionalNullable[float] = UNSET
    bmad: OptionalNullable[float] = UNSET
    max_med: OptionalNullable[float] = Field(default=UNSET, alias="maxMed")
    coff: OptionalNullable[float] = UNSET
    hitc: OptionalNullable[float] = UNSET
    tmpi: OptionalNullable[int] = UNSET
    chid: OptionalNullable[int] = UNSET
    spid: OptionalNullable[str] = UNSET
    s0id: OptionalNullable[int] = UNSET
    s1id: OptionalNullable[int] = UNSET
    s2id: OptionalNullable[int] = UNSET
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class ScAllDataResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    aeid: NotRequired[int | None]
    assay_component_endpoint_name: NotRequired[str | None]
    acid: NotRequired[int | None]
    conc: NotRequired[float | None]
    bval: NotRequired[float | None]
    pval: NotRequired[float | None]
    resp: NotRequired[float | None]
    bmad: NotRequired[float | None]
    max_med: NotRequired[float | None]
    coff: NotRequired[float | None]
    hitc: NotRequired[float | None]
    tmpi: NotRequired[int | None]
    chid: NotRequired[int | None]
    spid: NotRequired[str | None]
    s0id: NotRequired[int | None]
    s1id: NotRequired[int | None]
    s2id: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
