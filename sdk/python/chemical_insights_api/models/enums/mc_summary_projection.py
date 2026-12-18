from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class McSummaryProjection(str, Enum):
    CIPHER_MC_SUM_MED_AC50 = "cipher-mc-sum-med-ac50"

    __str__ = str.__str__


McSummaryProjectionOrStr: TypeAlias = Annotated[McSummaryProjection | str, open_enum_validator(McSummaryProjection)]
