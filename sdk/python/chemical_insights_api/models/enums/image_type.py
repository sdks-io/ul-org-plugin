from enum import Enum
from typing import Annotated, TypeAlias

from ...core import open_enum_validator


class ImageType(str, Enum):
    PNG = "png"
    SVG = "svg"

    __str__ = str.__str__


ImageTypeOrStr: TypeAlias = Annotated[ImageType | str, open_enum_validator(ImageType)]
