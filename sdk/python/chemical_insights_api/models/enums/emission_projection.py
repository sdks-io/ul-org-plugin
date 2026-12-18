from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class EmissionProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_EMISSION_SUMMARY = "cipher-emission-summary"
    CIPHER_EMISSION_SUMMARY2 = "CIPHER_EMISSION_SUMMARY"

    __str__ = str.__str__


EmissionProjectionOrStr: TypeAlias = Annotated[EmissionProjection | str, open_enum_validator(EmissionProjection)]
