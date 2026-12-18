from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ChemicalCollectionCatalogFullResponse(SdkBaseModel):
    """Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)"""

    id: int
    """Database primary key for the collection"""

    name: OptionalNullable[str] = UNSET
    """Short name for collection"""

    description: OptionalNullable[str] = UNSET
    """Collection description"""

    chemical_count: OptionalNullable[int] = Field(default=UNSET, alias="chemicalCount")
    """Number of chemicals in collection"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    reference_url: OptionalNullable[str] = Field(default=UNSET, alias="referenceUrl")
    """Collection reference URL"""

    updated_at: OptionalNullable[Date] = Field(default=UNSET, alias="updatedAt")
    """Date of last metadata update"""

    created_at: OptionalNullable[Date] = Field(default=UNSET, alias="createdAt")
    """Date of creation"""

    weight: OptionalNullable[float] = UNSET
    """Collection display weight (higher weight = higher importance)"""

    collection_id: OptionalNullable[int] = Field(default=UNSET, alias="collectionId")
    """Collection identifier stored in the collection_id column"""

    is_generated: OptionalNullable[bool] = Field(default=UNSET, alias="isGenerated")
    """Were chemicals assigned to this collection programmatically?"""

    last_synced_at: OptionalNullable[RFC3339DateTime] = Field(default=UNSET, alias="lastSyncedAt")
    """Date of last sync to source (either manual or programmatic)"""

    display_cipher_chemistry: OptionalNullable[bool] = Field(default=UNSET, alias="displayCipherChemistry")
    """Display collection in the chemistry module of the CIPHER app"""

    display_cipher_exposure: OptionalNullable[bool] = Field(default=UNSET, alias="displayCipherExposure")
    """Display collection in the exposure module of the CIPHER app"""

    display_cipher_hazard: OptionalNullable[bool] = Field(default=UNSET, alias="displayCipherHazard")
    """Display collection in the hazard module of the CIPHER app"""

    display_cipher_tk: OptionalNullable[bool] = Field(default=UNSET, alias="displayCipherTk")
    """Display collection in the toxicokinetics module of the CIPHER app"""

    projection: Literal["full"] = "full"
    """Projection discriminator identifying this response variant"""


class ChemicalCollectionCatalogFullResponseDict(TypedDict):
    id: int
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    chemical_count: NotRequired[int | None]
    export_date: Date
    data_version: str
    reference_url: NotRequired[str | None]
    updated_at: NotRequired[Date | None]
    created_at: NotRequired[Date | None]
    weight: NotRequired[float | None]
    collection_id: NotRequired[int | None]
    is_generated: NotRequired[bool | None]
    last_synced_at: NotRequired[RFC3339DateTime | None]
    display_cipher_chemistry: NotRequired[bool | None]
    display_cipher_exposure: NotRequired[bool | None]
    display_cipher_hazard: NotRequired[bool | None]
    display_cipher_tk: NotRequired[bool | None]
    projection: Literal["full"]
