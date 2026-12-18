from __future__ import annotations

from typing import Any, Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, RFC3339DateTime, SdkBaseModel


class HttrSignatureDetailResponse(SdkBaseModel):
    """HTTR signature detail response"""

    id: int
    httr_signature_id: OptionalNullable[int] = Field(default=UNSET, alias="httrSignatureId")
    profile_series_id: OptionalNullable[int] = Field(default=UNSET, alias="profileSeriesId")
    profile_study_id: OptionalNullable[int] = Field(default=UNSET, alias="profileStudyId")
    profile_chem_sample_id: OptionalNullable[int] = Field(default=UNSET, alias="profileChemSampleId")
    cichem_id: str = Field(alias="cichemId")
    spid: OptionalNullable[str] = UNSET
    species: OptionalNullable[str] = UNSET
    cell_type: OptionalNullable[str] = Field(default=UNSET, alias="cellType")
    is_displayed: OptionalNullable[bool] = Field(default=UNSET, alias="isDisplayed")
    sig_name: OptionalNullable[str] = Field(default=UNSET, alias="sigName")
    target: OptionalNullable[str] = UNSET
    hitcall: OptionalNullable[float] = UNSET
    fit_method: OptionalNullable[str] = Field(default=UNSET, alias="fitMethod")
    top_over_cutoff: OptionalNullable[float] = Field(default=UNSET, alias="topOverCutoff")
    bmd: OptionalNullable[float] = UNSET
    bmdl: OptionalNullable[float] = UNSET
    bmdu: OptionalNullable[float] = UNSET
    bmr: OptionalNullable[float] = UNSET
    ac50: OptionalNullable[float] = UNSET
    series_name: OptionalNullable[str] = Field(default=UNSET, alias="seriesName")
    profile_series_name: OptionalNullable[str] = Field(default=UNSET, alias="profileSeriesName")
    trt_cond: OptionalNullable[str] = Field(default=UNSET, alias="trtCond")
    exp_lower: OptionalNullable[float] = Field(default=UNSET, alias="expLower")
    exp_upper: OptionalNullable[float] = Field(default=UNSET, alias="expUpper")
    exp_unit: OptionalNullable[str] = Field(default=UNSET, alias="expUnit")
    exp_n: OptionalNullable[int] = Field(default=UNSET, alias="expN")
    exp_all: Optional[Any] = Field(default=UNSET, alias="expAll")
    """Exposure values as JSON; structure varies by source"""

    ctrl_type: OptionalNullable[str] = Field(default=UNSET, alias="ctrlType")
    sig_desc: OptionalNullable[str] = Field(default=UNSET, alias="sigDesc")
    sig_source: OptionalNullable[str] = Field(default=UNSET, alias="sigSource")
    sub_source: OptionalNullable[str] = Field(default=UNSET, alias="subSource")
    is_directed: OptionalNullable[bool] = Field(default=UNSET, alias="isDirected")
    is_ref: OptionalNullable[bool] = Field(default=UNSET, alias="isRef")
    pg_id: OptionalNullable[str] = Field(default=UNSET, alias="pgId")
    block_id: OptionalNullable[str] = Field(default=UNSET, alias="blockId")
    is_env_sample: OptionalNullable[bool] = Field(default=UNSET, alias="isEnvSample")
    is_mixture: OptionalNullable[bool] = Field(default=UNSET, alias="isMixture")
    solvent: OptionalNullable[str] = UNSET
    study_name: OptionalNullable[str] = Field(default=UNSET, alias="studyName")
    study_title: OptionalNullable[str] = Field(default=UNSET, alias="studyTitle")
    study_source: OptionalNullable[str] = Field(default=UNSET, alias="studySource")
    is_in_vitro: OptionalNullable[bool] = Field(default=UNSET, alias="isInVitro")
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")
    projection: Literal["detail"] = "detail"


class HttrSignatureDetailResponseDict(TypedDict):
    id: int
    httr_signature_id: NotRequired[int | None]
    profile_series_id: NotRequired[int | None]
    profile_study_id: NotRequired[int | None]
    profile_chem_sample_id: NotRequired[int | None]
    cichem_id: str
    spid: NotRequired[str | None]
    species: NotRequired[str | None]
    cell_type: NotRequired[str | None]
    is_displayed: NotRequired[bool | None]
    sig_name: NotRequired[str | None]
    target: NotRequired[str | None]
    hitcall: NotRequired[float | None]
    fit_method: NotRequired[str | None]
    top_over_cutoff: NotRequired[float | None]
    bmd: NotRequired[float | None]
    bmdl: NotRequired[float | None]
    bmdu: NotRequired[float | None]
    bmr: NotRequired[float | None]
    ac50: NotRequired[float | None]
    series_name: NotRequired[str | None]
    profile_series_name: NotRequired[str | None]
    trt_cond: NotRequired[str | None]
    exp_lower: NotRequired[float | None]
    exp_upper: NotRequired[float | None]
    exp_unit: NotRequired[str | None]
    exp_n: NotRequired[int | None]
    exp_all: NotRequired[Any]
    ctrl_type: NotRequired[str | None]
    sig_desc: NotRequired[str | None]
    sig_source: NotRequired[str | None]
    sub_source: NotRequired[str | None]
    is_directed: NotRequired[bool | None]
    is_ref: NotRequired[bool | None]
    pg_id: NotRequired[str | None]
    block_id: NotRequired[str | None]
    is_env_sample: NotRequired[bool | None]
    is_mixture: NotRequired[bool | None]
    solvent: NotRequired[str | None]
    study_name: NotRequired[str | None]
    study_title: NotRequired[str | None]
    study_source: NotRequired[str | None]
    is_in_vitro: NotRequired[bool | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
