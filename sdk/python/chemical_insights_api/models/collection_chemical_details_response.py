from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class CollectionChemicalDetailsResponse(SdkBaseModel):
    """Collection-chemical link from cichem_views.mv_collection_chemicals enriched with chemical details
    (chemicaldetails projection). Junction table for collection-chemical relationships from CIIW Chemistry"""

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

    chemical_identifier_id: OptionalNullable[int] = Field(default=UNSET, alias="chemicalIdentifierId")
    """Database ID for chemical (internal), from the chemical details"""

    chemical_primary_name: OptionalNullable[str] = Field(default=UNSET, alias="chemicalPrimaryName")
    """Primary name of the chemical"""

    chemical_casrn: OptionalNullable[str] = Field(default=UNSET, alias="chemicalCasrn")
    """CAS Registry Number of the chemical"""

    cichem_id: str = Field(alias="cichemId")
    """Formatted checksum string ID for chemical"""

    projection: Literal["chemicaldetails"] = "chemicaldetails"
    """Projection discriminator identifying this response variant"""


class CollectionChemicalDetailsResponseDict(TypedDict):
    id: int
    collection_id: NotRequired[int | None]
    chemical_id: NotRequired[int | None]
    export_date: Date
    data_version: str
    chemical_identifier_id: NotRequired[int | None]
    chemical_primary_name: NotRequired[str | None]
    chemical_casrn: NotRequired[str | None]
    cichem_id: str
    projection: Literal["chemicaldetails"]
