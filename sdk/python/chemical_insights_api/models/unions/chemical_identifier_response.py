from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..chemical_identifier_full_response import ChemicalIdentifierFullResponse, ChemicalIdentifierFullResponseDict
from ..chemical_identifier_header_response import ChemicalIdentifierHeaderResponse, ChemicalIdentifierHeaderResponseDict
from ..chemical_identifier_synonyms_response import (
    ChemicalIdentifierSynonymsResponse,
    ChemicalIdentifierSynonymsResponseDict,
)

ChemicalIdentifierResponse: TypeAlias = Annotated[
    (
        Annotated[ChemicalIdentifierFullResponse, Tag("full")]
        | Annotated[ChemicalIdentifierHeaderResponse, Tag("header")]
        | Annotated[ChemicalIdentifierSynonymsResponse, Tag("synonyms")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Chemical identifier row; the projection property selects the variant"""

ChemicalIdentifierResponseDict: TypeAlias = (
    ChemicalIdentifierFullResponseDict | ChemicalIdentifierHeaderResponseDict | ChemicalIdentifierSynonymsResponseDict
)
