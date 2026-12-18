from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class IntakePredictionSeem3ConsensusHistoResponse(SdkBaseModel):
    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

    p50: OptionalNullable[float] = UNSET
    """Median exposure prediction"""

    projection: Literal["seem3-consensus-histo"] = "seem3-consensus-histo"


class IntakePredictionSeem3ConsensusHistoResponseDict(TypedDict):
    cichem_id: str
    p50: NotRequired[float | None]
    projection: Literal["seem3-consensus-histo"]
