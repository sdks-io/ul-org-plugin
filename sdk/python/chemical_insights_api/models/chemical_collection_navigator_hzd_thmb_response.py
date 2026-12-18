from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class ChemicalCollectionNavigatorHzdThmbResponse(SdkBaseModel):
    """Hazard thumbnail data-domain summary collection (cipher-hzd-thmb projection). Chemical collections summarizing
    the chemical coverage in each data domain (i.e. exposure, toxicokinetics, hazard, risk)."""

    id: int
    """Database primary key for the data-domain summary collection"""

    collection_id: OptionalNullable[int] = Field(default=UNSET, alias="collectionId")
    """Collection identifier stored in the collection_id column"""

    weight: OptionalNullable[float] = UNSET
    """Collection weight (higher weight = higher priority)"""

    description: OptionalNullable[str] = UNSET
    """Collection description"""

    chemical_count: OptionalNullable[int] = Field(default=UNSET, alias="chemicalCount")
    """Number of chemicals in collection"""

    name: OptionalNullable[str] = UNSET
    """Short name for collection"""

    subgroup: OptionalNullable[str] = UNSET
    """Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility"""

    subdomain: OptionalNullable[str] = UNSET
    """Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information)"""

    subdomain_count: OptionalNullable[int] = Field(default=UNSET, alias="subdomainCount")
    """Number of chemicals in the subdomain"""

    total_count: OptionalNullable[int] = Field(default=UNSET, alias="totalCount")
    """Number of chemicals in the full data domain"""

    projection: Literal["cipher-hzd-thmb"] = "cipher-hzd-thmb"
    """Projection discriminator identifying this response variant"""


class ChemicalCollectionNavigatorHzdThmbResponseDict(TypedDict):
    id: int
    collection_id: NotRequired[int | None]
    weight: NotRequired[float | None]
    description: NotRequired[str | None]
    chemical_count: NotRequired[int | None]
    name: NotRequired[str | None]
    subgroup: NotRequired[str | None]
    subdomain: NotRequired[str | None]
    subdomain_count: NotRequired[int | None]
    total_count: NotRequired[int | None]
    projection: Literal["cipher-hzd-thmb"]
