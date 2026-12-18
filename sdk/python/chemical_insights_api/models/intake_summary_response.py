from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class IntakeSummaryResponse(SdkBaseModel):
    percentile_inference: OptionalNullable[float] = Field(default=UNSET, alias="percentileInference")
    """Demographic percentile for inference data"""

    rank_inference: OptionalNullable[float] = Field(default=UNSET, alias="rankInference")
    """Demographic rank for inference data"""

    total_chems_inferences: OptionalNullable[int] = Field(default=UNSET, alias="totalChemsInferences")
    """Total number of chemicals in inferences data with Total demographic"""

    exposure_inference: OptionalNullable[float] = Field(default=UNSET, alias="exposureInference")
    """50th percentile exposure value (p50) from inference data"""

    percentile_prediction: OptionalNullable[float] = Field(default=UNSET, alias="percentilePrediction")
    """Method demographic percentile for prediction data"""

    rank_prediction: OptionalNullable[float] = Field(default=UNSET, alias="rankPrediction")
    """Method demographic rank for prediction data"""

    total_chems_predictions: OptionalNullable[int] = Field(default=UNSET, alias="totalChemsPredictions")
    """Total number of chemicals in predictions data with Total demographic and SEEM3-Consensus method"""

    exposure_prediction: OptionalNullable[float] = Field(default=UNSET, alias="exposurePrediction")
    """50th percentile exposure value (p50) from prediction data"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    method: OptionalNullable[str] = UNSET
    """Exposure prediction method"""

    demographic: OptionalNullable[str] = UNSET
    """Demographic group"""


class IntakeSummaryResponseDict(TypedDict):
    percentile_inference: NotRequired[float | None]
    rank_inference: NotRequired[float | None]
    total_chems_inferences: NotRequired[int | None]
    exposure_inference: NotRequired[float | None]
    percentile_prediction: NotRequired[float | None]
    rank_prediction: NotRequired[float | None]
    total_chems_predictions: NotRequired[int | None]
    exposure_prediction: NotRequired[float | None]
    cichem_id: str
    method: NotRequired[str | None]
    demographic: NotRequired[str | None]
