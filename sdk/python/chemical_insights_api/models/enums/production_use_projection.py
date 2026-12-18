from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ProductionUseProjection(str, Enum):
    DETAIL = "detail"
    CIPHER_EMISSION_SUMMARY = "cipher-emission-summary"
    CIPHER_PROD_VOL = "cipher-prod-vol"
    CIPHER_EMISSION_SUMMARY2 = "CIPHER_EMISSION_SUMMARY"
    CIPHER_PROD_VOL2 = "CIPHER_PROD_VOL"

    __str__ = str.__str__


ProductionUseProjectionOrStr: TypeAlias = Annotated[
    ProductionUseProjection | str, open_enum_validator(ProductionUseProjection)
]
