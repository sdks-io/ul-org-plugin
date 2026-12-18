from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..in_vivo_dose_response_search_response import (
    InVivoDoseResponseSearchResponse,
    InVivoDoseResponseSearchResponseDict,
)
from ..in_vivo_endocrine_screening_search_response import (
    InVivoEndocrineScreeningSearchResponse,
    InVivoEndocrineScreeningSearchResponseDict,
)
from ..in_vivo_human_search_response import InVivoHumanSearchResponse, InVivoHumanSearchResponseDict
from ..in_vivo_mortality_response_search_response import (
    InVivoMortalityResponseSearchResponse,
    InVivoMortalityResponseSearchResponseDict,
)
from ..in_vivo_navigator_search_response import InVivoNavigatorSearchResponse, InVivoNavigatorSearchResponseDict
from ..in_vivo_summary_detail_search_response import (
    InVivoSummaryDetailSearchResponse,
    InVivoSummaryDetailSearchResponseDict,
)

InVivoSummaryLookupProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[InVivoSummaryDetailSearchResponse, Tag("detail")]
        | Annotated[InVivoNavigatorSearchResponse, Tag("cipher-exec-summary")]
        | Annotated[InVivoHumanSearchResponse, Tag("in-vivo-human")]
        | Annotated[InVivoDoseResponseSearchResponse, Tag("in-vivo-dose-response")]
        | Annotated[InVivoEndocrineScreeningSearchResponse, Tag("in-vivo-endocrine-screening")]
        | Annotated[InVivoMortalityResponseSearchResponse, Tag("in-vivo-mortality-response")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""In vivo summary search wrapper for GET and POST by CiChem ID; the projection property selects the variant."""

InVivoSummaryLookupProjectionResponseDict: TypeAlias = (
    InVivoSummaryDetailSearchResponseDict
    | InVivoNavigatorSearchResponseDict
    | InVivoHumanSearchResponseDict
    | InVivoDoseResponseSearchResponseDict
    | InVivoEndocrineScreeningSearchResponseDict
    | InVivoMortalityResponseSearchResponseDict
)
