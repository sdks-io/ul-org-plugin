from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class McSummaryNavigatorMcSumMedAc50Response(SdkBaseModel):
    """Cipher mc summary median AC50 projection: cichem/DTXSID, median AC50, and its log10."""

    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    median_ac50: OptionalNullable[float] = Field(default=UNSET, alias="medianAc50")
    log10_median_ac50: OptionalNullable[float] = Field(default=UNSET, alias="log10MedianAc50")


class McSummaryNavigatorMcSumMedAc50ResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    median_ac50: NotRequired[float | None]
    log10_median_ac50: NotRequired[float | None]
