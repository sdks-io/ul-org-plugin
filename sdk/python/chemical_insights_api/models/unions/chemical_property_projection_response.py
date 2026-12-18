from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..chemical_property_cipher_chem_props_response import (
    ChemicalPropertyCipherChemPropsResponse,
    ChemicalPropertyCipherChemPropsResponseDict,
)
from ..chemical_property_detail_response import ChemicalPropertyDetailResponse, ChemicalPropertyDetailResponseDict

ChemicalPropertyProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[ChemicalPropertyDetailResponse, Tag("detail")]
        | Annotated[ChemicalPropertyCipherChemPropsResponse, Tag("cipher-chem-props")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Chemical properties row; the projection property selects the variant. 'detail' is the default raw-row variant
returned when no projection is requested."""

ChemicalPropertyProjectionResponseDict: TypeAlias = (
    ChemicalPropertyDetailResponseDict | ChemicalPropertyCipherChemPropsResponseDict
)
