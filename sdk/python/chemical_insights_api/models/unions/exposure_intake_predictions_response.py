from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Field

from ...core import Unknown
from ..intake_prediction_list_response import IntakePredictionListResponse, IntakePredictionListResponseDict
from ..intake_prediction_seem3_consensus_histo_response import (
    IntakePredictionSeem3ConsensusHistoResponse,
    IntakePredictionSeem3ConsensusHistoResponseDict,
)

ExposureIntakePredictionsResponse: TypeAlias = Annotated[
    IntakePredictionListResponse | list[IntakePredictionSeem3ConsensusHistoResponse] | Unknown,
    Field(union_mode="left_to_right"),
]

ExposureIntakePredictionsResponseDict: TypeAlias = (
    IntakePredictionListResponseDict | list[IntakePredictionSeem3ConsensusHistoResponseDict]
)
