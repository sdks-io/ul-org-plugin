from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class StudyDetectionNavigatorBySourceResponse(SdkBaseModel):
    """Study detections aggregated by source and medium for Navigator group population analysis"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    harmonized_medium: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium classification"""

    short_source_name: OptionalNullable[str] = Field(default=UNSET, alias="shortSourceName")
    """Short source name for grouping"""

    n_studies: OptionalNullable[int] = Field(default=UNSET, alias="nStudies")
    """Count of distinct studies"""

    projection: Literal["cipher-grp-pop-by-source"] = "cipher-grp-pop-by-source"


class StudyDetectionNavigatorBySourceResponseDict(TypedDict):
    cichem_id: str
    harmonized_medium: NotRequired[str | None]
    short_source_name: NotRequired[str | None]
    n_studies: NotRequired[int | None]
    projection: Literal["cipher-grp-pop-by-source"]
