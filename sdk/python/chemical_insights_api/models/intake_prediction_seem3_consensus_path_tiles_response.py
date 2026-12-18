from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class IntakePredictionSeem3ConsensusPathTilesResponse(SdkBaseModel):
    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

    probability_dietary: OptionalNullable[float] = Field(default=UNSET, alias="probabilityDietary")
    """Probability of dietary pathway from SEEM framework, rounded to two decimal places"""

    probability_residential: OptionalNullable[float] = Field(default=UNSET, alias="probabilityResidential")
    """Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places"""

    probability_ffpesticide: OptionalNullable[float] = Field(default=UNSET, alias="probabilityFfpesticide")
    """Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places"""

    probability_industrial: OptionalNullable[float] = Field(default=UNSET, alias="probabilityIndustrial")
    """Probability of industrial pathway from SEEM framework, rounded to two decimal places"""

    in_seem_ad: OptionalNullable[bool] = Field(default=UNSET, alias="inSeemAd")
    """Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists"""

    projection: Literal["seem3-consensus-path-tiles"] = "seem3-consensus-path-tiles"


class IntakePredictionSeem3ConsensusPathTilesResponseDict(TypedDict):
    cichem_id: str
    probability_dietary: NotRequired[float | None]
    probability_residential: NotRequired[float | None]
    probability_ffpesticide: NotRequired[float | None]
    probability_industrial: NotRequired[float | None]
    in_seem_ad: NotRequired[bool | None]
    projection: Literal["seem3-consensus-path-tiles"]
