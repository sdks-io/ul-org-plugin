from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class ChemicalCollectionCatalogStandardResponse(SdkBaseModel):
    """Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)"""

    id: int
    """Database primary key for the collection"""

    name: OptionalNullable[str] = UNSET
    """Short name for collection"""

    description: OptionalNullable[str] = UNSET
    """Collection description"""

    chemical_count: OptionalNullable[int] = Field(default=UNSET, alias="chemicalCount")
    """Number of chemicals in collection"""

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

    projection: Literal["standard"] = "standard"
    """Projection discriminator identifying this response variant"""


class ChemicalCollectionCatalogStandardResponseDict(TypedDict):
    id: int
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    chemical_count: NotRequired[int | None]
    reference_url: NotRequired[str | None]
    updated_at: NotRequired[Date | None]
    created_at: NotRequired[Date | None]
    weight: NotRequired[float | None]
    collection_id: NotRequired[int | None]
    projection: Literal["standard"]
