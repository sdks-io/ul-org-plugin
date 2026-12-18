from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..intake_prediction_detail_response import IntakePredictionDetailResponse, IntakePredictionDetailResponseDict
from ..intake_prediction_seem3_consensus_path_tiles_response import (
    IntakePredictionSeem3ConsensusPathTilesResponse,
    IntakePredictionSeem3ConsensusPathTilesResponseDict,
)

IntakePredictionLookupProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[IntakePredictionDetailResponse, Tag("detail")]
        | Annotated[IntakePredictionSeem3ConsensusPathTilesResponse, Tag("seem3-consensus-path-tiles")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Exposure prediction row for search by CiChem ID; the projection property selects the variant."""

IntakePredictionLookupProjectionResponseDict: TypeAlias = (
    IntakePredictionDetailResponseDict | IntakePredictionSeem3ConsensusPathTilesResponseDict
)
