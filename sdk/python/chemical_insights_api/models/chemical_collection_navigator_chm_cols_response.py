from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ChemicalCollectionNavigatorChmColsResponse(SdkBaseModel):
    """Chemistry navigator collection (cipher-chm-cols projection) from cichem_views.mv_collections with its collection
    tags"""

    id: int
    """Database primary key for the collection"""

    collection_id: OptionalNullable[int] = Field(default=UNSET, alias="collectionId")
    """Collection identifier stored in the collection_id column"""

    name: OptionalNullable[str] = UNSET
    """Short name for collection"""

    description: OptionalNullable[str] = UNSET
    """Collection description"""

    chemical_count: OptionalNullable[int] = Field(default=UNSET, alias="chemicalCount")
    """Number of chemicals in collection"""

    collection_types: OptionalNullable[str] = Field(default=UNSET, alias="collectionTypes")
    """Semicolon-separated names of the collection's domain tags (types), ordered by tag weight descending then name;
    null if the collection has none"""

    updated_at: OptionalNullable[Date] = Field(default=UNSET, alias="updatedAt")
    """Date of last metadata update"""

    weight: OptionalNullable[float] = UNSET
    """Collection display weight (higher weight = higher importance)"""

    last_synced_at: OptionalNullable[RFC3339DateTime] = Field(default=UNSET, alias="lastSyncedAt")
    """Date of last sync to source (either manual or programmatic)"""

    reference_url: OptionalNullable[str] = Field(default=UNSET, alias="referenceUrl")
    """Collection reference URL"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    projection: Literal["cipher-chm-cols"] = "cipher-chm-cols"
    """Projection discriminator identifying this response variant"""


class ChemicalCollectionNavigatorChmColsResponseDict(TypedDict):
    id: int
    collection_id: NotRequired[int | None]
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    chemical_count: NotRequired[int | None]
    collection_types: NotRequired[str | None]
    updated_at: NotRequired[Date | None]
    weight: NotRequired[float | None]
    last_synced_at: NotRequired[RFC3339DateTime | None]
    reference_url: NotRequired[str | None]
    export_date: Date
    data_version: str
    projection: Literal["cipher-chm-cols"]
