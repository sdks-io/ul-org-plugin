from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..assessment_cancer_potency_search_response import (
    AssessmentCancerPotencySearchResponse,
    AssessmentCancerPotencySearchResponseDict,
)
from ..assessment_detail_search_response import AssessmentDetailSearchResponse, AssessmentDetailSearchResponseDict
from ..assessment_navigator_search_response import (
    AssessmentNavigatorSearchResponse,
    AssessmentNavigatorSearchResponseDict,
)
from ..assessment_noncancer_search_response import (
    AssessmentNoncancerSearchResponse,
    AssessmentNoncancerSearchResponseDict,
)

AssessmentProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[AssessmentDetailSearchResponse, Tag("detail")]
        | Annotated[AssessmentNavigatorSearchResponse, Tag("cipher-exec-summary")]
        | Annotated[AssessmentNoncancerSearchResponse, Tag("noncancer-assessments")]
        | Annotated[AssessmentCancerPotencySearchResponse, Tag("assessments-cancer-potency")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Assessment search wrapper for GET and POST by CiChem ID; the projection property selects the variant."""

AssessmentProjectionResponseDict: TypeAlias = (
    AssessmentDetailSearchResponseDict
    | AssessmentNavigatorSearchResponseDict
    | AssessmentNoncancerSearchResponseDict
    | AssessmentCancerPotencySearchResponseDict
)
