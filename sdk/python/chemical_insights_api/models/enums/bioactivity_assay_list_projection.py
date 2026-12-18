from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class BioactivityAssayListProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_POTENCY_ASSAY_LIST = "cipher-potency-assay-list"
    CIPHER_POTENCY_TISSUE = "cipher-potency-tissue"

    __str__ = str.__str__


BioactivityAssayListProjectionOrStr: TypeAlias = Annotated[
    BioactivityAssayListProjection | str, open_enum_validator(BioactivityAssayListProjection)
]
