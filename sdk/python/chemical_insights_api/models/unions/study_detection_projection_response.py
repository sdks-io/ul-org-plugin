from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..study_detection_detail_response import StudyDetectionDetailResponse, StudyDetectionDetailResponseDict
from ..study_detection_navigator_by_country_response import (
    StudyDetectionNavigatorByCountryResponse,
    StudyDetectionNavigatorByCountryResponseDict,
)
from ..study_detection_navigator_by_source_response import (
    StudyDetectionNavigatorBySourceResponse,
    StudyDetectionNavigatorBySourceResponseDict,
)

StudyDetectionProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[StudyDetectionDetailResponse, Tag("detail")]
        | Annotated[StudyDetectionNavigatorBySourceResponse, Tag("cipher-grp-pop-by-source")]
        | Annotated[StudyDetectionNavigatorByCountryResponse, Tag("cipher-grp-pop-by-country")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Study detections row search by CiChem ID; the projection property selects the variant."""

StudyDetectionProjectionResponseDict: TypeAlias = (
    StudyDetectionDetailResponseDict
    | StudyDetectionNavigatorBySourceResponseDict
    | StudyDetectionNavigatorByCountryResponseDict
)
