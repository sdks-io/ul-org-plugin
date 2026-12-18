from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class CollectionChemicalFullResponse(SdkBaseModel):
    """Collection-chemical link from cichem_views.mv_collection_chemicals (full projection). Junction table for
    collection-chemical relationships from CIIW Chemistry"""

    id: int
    """Data Platform surrogate key"""

    collection_id: OptionalNullable[int] = Field(default=UNSET, alias="collectionId")
    """Database ID for collection (FK to mv_collections.id)"""

    chemical_id: OptionalNullable[int] = Field(default=UNSET, alias="chemicalId")
    """Database ID for chemical (FK to mv_chemical_compounds.id)"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    projection: Literal["full"] = "full"
    """Projection discriminator identifying this response variant"""


class CollectionChemicalFullResponseDict(TypedDict):
    id: int
    collection_id: NotRequired[int | None]
    chemical_id: NotRequired[int | None]
    export_date: Date
    data_version: str
    projection: Literal["full"]
