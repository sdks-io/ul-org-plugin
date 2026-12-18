from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class CollectionChemicalNavigatorChmColsHistoResponse(SdkBaseModel):
    """Collection-type histogram bucket for the chemistry navigator (cipher-chm-cols-histo projection): number of the
    chemical's collections per collection tag (type)"""

    collection_type: Optional[str] = Field(default=UNSET, alias="collectionType")
    """Name of tag (collection type); Unspecified groups collections with no domain tag"""

    collection_type_description: Optional[str] = Field(default=UNSET, alias="collectionTypeDescription")
    """Description of tag"""

    weight: Optional[float] = UNSET
    """Weight of the collection tag (higher weight = higher importance); -1 for the Unspecified bucket"""

    collection_count: Optional[int] = Field(default=UNSET, alias="collectionCount")
    """Number of collections with this tag"""

    projection: Literal["cipher-chm-cols-histo"] = "cipher-chm-cols-histo"
    """Projection discriminator identifying this response variant"""


class CollectionChemicalNavigatorChmColsHistoResponseDict(TypedDict):
    collection_type: NotRequired[str]
    collection_type_description: NotRequired[str]
    weight: NotRequired[float]
    collection_count: NotRequired[int]
    projection: Literal["cipher-chm-cols-histo"]
