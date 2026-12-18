from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class CollectionCatalogProjection(str, Enum):
    STANDARD = "standard"
    FULL = "full"
    CIPHER_CHM_COLS_HISTO = "cipher-chm-cols-histo"
    CIPHER_CHM_COLS = "cipher-chm-cols"
    CIPHER_EXP_COLS = "cipher-exp-cols"
    CIPHER_EXP_COLS_HISTO = "cipher-exp-cols-histo"
    CIPHER_EXP_THMB = "cipher-exp-thmb"
    CIPHER_HZD_COLS_HISTO = "cipher-hzd-cols-histo"
    CIPHER_HZD_COLS = "cipher-hzd-cols"
    CIPHER_HZD_THMB = "cipher-hzd-thmb"
    CIPHER_TK_COLS_HISTO = "cipher-tk-cols-histo"
    CIPHER_TK_COLS = "cipher-tk-cols"
    CIPHER_TK_THMB = "cipher-tk-thmb"

    __str__ = str.__str__


CollectionCatalogProjectionOrStr: TypeAlias = Annotated[
    CollectionCatalogProjection | str, open_enum_validator(CollectionCatalogProjection)
]
