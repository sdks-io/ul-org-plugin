from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class AssessmentProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_EXEC_SUMMARY = "cipher-exec-summary"
    NONCANCER_ASSESSMENTS = "noncancer-assessments"
    ASSESSMENTS_CANCER_POTENCY = "assessments-cancer-potency"

    __str__ = str.__str__


AssessmentProjectionOrStr: TypeAlias = Annotated[AssessmentProjection | str, open_enum_validator(AssessmentProjection)]
