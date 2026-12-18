from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..collection_chemical_details_response import (
    CollectionChemicalDetailsResponse,
    CollectionChemicalDetailsResponseDict,
)
from ..collection_chemical_full_response import CollectionChemicalFullResponse, CollectionChemicalFullResponseDict

CollectionChemicalByCollectionResponse: TypeAlias = Annotated[
    (
        Annotated[CollectionChemicalFullResponse, Tag("full")]
        | Annotated[CollectionChemicalDetailsResponse, Tag("chemicaldetails")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Collection-chemical row looked up by collection id; the projection property selects the variant"""

CollectionChemicalByCollectionResponseDict: TypeAlias = (
    CollectionChemicalFullResponseDict | CollectionChemicalDetailsResponseDict
)
