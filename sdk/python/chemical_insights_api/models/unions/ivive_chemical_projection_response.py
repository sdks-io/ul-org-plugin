from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..ivive_chemical_detail_response import IviveChemicalDetailResponse, IviveChemicalDetailResponseDict
from ..ivive_chemical_navigator_response import IviveChemicalNavigatorResponse, IviveChemicalNavigatorResponseDict

IviveChemicalProjectionResponse: TypeAlias = Annotated[
    (
        Annotated[IviveChemicalDetailResponse, Tag("detail")]
        | Annotated[IviveChemicalNavigatorResponse, Tag("cipher-ivive-chemicals")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""IVIVE chemicals row for search by CiChem ID; the projection property selects the variant."""

IviveChemicalProjectionResponseDict: TypeAlias = IviveChemicalDetailResponseDict | IviveChemicalNavigatorResponseDict
