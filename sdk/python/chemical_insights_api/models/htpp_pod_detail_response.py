from __future__ import annotations

from typing import Any, Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, RFC3339DateTime, SdkBaseModel


class HtppPodDetailResponse(SdkBaseModel):
    """HTPP POD detail response"""

    id: int
    profile_series_id: OptionalNullable[int] = Field(default=UNSET, alias="profileSeriesId")
    profile_metric_id: OptionalNullable[int] = Field(default=UNSET, alias="profileMetricId")
    profile_study_id: OptionalNullable[int] = Field(default=UNSET, alias="profileStudyId")
    profile_chem_sample_id: OptionalNullable[int] = Field(default=UNSET, alias="profileChemSampleId")
    cichem_id: str = Field(alias="cichemId")
    study_type: OptionalNullable[str] = Field(default=UNSET, alias="studyType")
    species: OptionalNullable[str] = UNSET
    cell_type: OptionalNullable[str] = Field(default=UNSET, alias="cellType")
    is_displayed: OptionalNullable[bool] = Field(default=UNSET, alias="isDisplayed")
    pod: OptionalNullable[float] = UNSET
    is_active: OptionalNullable[bool] = Field(default=UNSET, alias="isActive")
    metric_name: OptionalNullable[str] = Field(default=UNSET, alias="metricName")
    metric_title: OptionalNullable[str] = Field(default=UNSET, alias="metricTitle")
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
    is_ref: OptionalNullable[bool] = Field(default=UNSET, alias="isRef")
    pg_id: OptionalNullable[str] = Field(default=UNSET, alias="pgId")
    block_id: OptionalNullable[str] = Field(default=UNSET, alias="blockId")
    is_env_sample: OptionalNullable[bool] = Field(default=UNSET, alias="isEnvSample")
    is_mixture: OptionalNullable[bool] = Field(default=UNSET, alias="isMixture")
    spid: OptionalNullable[str] = UNSET
    solvent: OptionalNullable[str] = UNSET
    study_name: OptionalNullable[str] = Field(default=UNSET, alias="studyName")
    study_title: OptionalNullable[str] = Field(default=UNSET, alias="studyTitle")
    study_source: OptionalNullable[str] = Field(default=UNSET, alias="studySource")
    min_category_name: OptionalNullable[str] = Field(default=UNSET, alias="minCategoryName")
    pod_ext: Optional[Any] = Field(default=UNSET, alias="podExt")
    """Extended point-of-departure data as JSON; structure varies by source"""

    metric_dict: Optional[Any] = Field(default=UNSET, alias="metricDict")
    """Data dictionary for the extra fields in podExt"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")
    projection: Literal["detail"] = "detail"


class HtppPodDetailResponseDict(TypedDict):
    id: int
    profile_series_id: NotRequired[int | None]
    profile_metric_id: NotRequired[int | None]
    profile_study_id: NotRequired[int | None]
    profile_chem_sample_id: NotRequired[int | None]
    cichem_id: str
    study_type: NotRequired[str | None]
    species: NotRequired[str | None]
    cell_type: NotRequired[str | None]
    is_displayed: NotRequired[bool | None]
    pod: NotRequired[float | None]
    is_active: NotRequired[bool | None]
    metric_name: NotRequired[str | None]
    metric_title: NotRequired[str | None]
    series_name: NotRequired[str | None]
    profile_series_name: NotRequired[str | None]
    trt_cond: NotRequired[str | None]
    exp_lower: NotRequired[float | None]
    exp_upper: NotRequired[float | None]
    exp_unit: NotRequired[str | None]
    exp_n: NotRequired[int | None]
    exp_all: NotRequired[Any]
    ctrl_type: NotRequired[str | None]
    is_ref: NotRequired[bool | None]
    pg_id: NotRequired[str | None]
    block_id: NotRequired[str | None]
    is_env_sample: NotRequired[bool | None]
    is_mixture: NotRequired[bool | None]
    spid: NotRequired[str | None]
    solvent: NotRequired[str | None]
    study_name: NotRequired[str | None]
    study_title: NotRequired[str | None]
    study_source: NotRequired[str | None]
    min_category_name: NotRequired[str | None]
    pod_ext: NotRequired[Any]
    metric_dict: NotRequired[Any]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
