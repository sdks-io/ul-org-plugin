from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class HtppCategoryResponse(SdkBaseModel):
    """HTPP category summary response"""

    id: int
    """Unique identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

    spid: OptionalNullable[str] = UNSET
    """Sample identifier"""

    species: OptionalNullable[str] = UNSET
    """Species"""

    cell_type: OptionalNullable[str] = Field(default=UNSET, alias="cellType")
    """Cell type"""

    cat_name: OptionalNullable[str] = Field(default=UNSET, alias="catName")
    """Category name"""

    htpp_channel: OptionalNullable[str] = Field(default=UNSET, alias="htppChannel")
    """HTPP channel"""

    htpp_module: OptionalNullable[str] = Field(default=UNSET, alias="htppModule")
    """HTPP module"""

    htpp_compartment: OptionalNullable[str] = Field(default=UNSET, alias="htppCompartment")
    """HTPP compartment"""

    hitcall: OptionalNullable[float] = UNSET
    """Hit call value"""

    ac50: OptionalNullable[float] = UNSET
    """AC50 value"""

    series_name: OptionalNullable[str] = Field(default=UNSET, alias="seriesName")
    """Series name"""

    profile_series_name: OptionalNullable[str] = Field(default=UNSET, alias="profileSeriesName")
    """Profile series name"""

    study_name: OptionalNullable[str] = Field(default=UNSET, alias="studyName")
    """Study name"""

    study_source: OptionalNullable[str] = Field(default=UNSET, alias="studySource")
    """Study source"""

    is_in_vitro: OptionalNullable[bool] = Field(default=UNSET, alias="isInVitro")
    """In vitro flag"""


class HtppCategoryResponseDict(TypedDict):
    id: int
    cichem_id: str
    spid: NotRequired[str | None]
    species: NotRequired[str | None]
    cell_type: NotRequired[str | None]
    cat_name: NotRequired[str | None]
    htpp_channel: NotRequired[str | None]
    htpp_module: NotRequired[str | None]
    htpp_compartment: NotRequired[str | None]
    hitcall: NotRequired[float | None]
    ac50: NotRequired[float | None]
    series_name: NotRequired[str | None]
    profile_series_name: NotRequired[str | None]
    study_name: NotRequired[str | None]
    study_source: NotRequired[str | None]
    is_in_vitro: NotRequired[bool | None]
