from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Field

from ...core import Unknown
from ..chemical_collection_list_response import ChemicalCollectionListResponse, ChemicalCollectionListResponseDict
from .chemical_collection_catalog_array_response import (
    ChemicalCollectionCatalogArrayResponse,
    ChemicalCollectionCatalogArrayResponseDict,
)

ChemicalCollectionsResponse: TypeAlias = Annotated[
    ChemicalCollectionListResponse | list[ChemicalCollectionCatalogArrayResponse] | Unknown,
    Field(union_mode="left_to_right"),
]

ChemicalCollectionsResponseDict: TypeAlias = (
    ChemicalCollectionListResponseDict | list[ChemicalCollectionCatalogArrayResponseDict]
)
