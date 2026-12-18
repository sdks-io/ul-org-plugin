from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class ChemicalIdentifierSynonymsResponse(SdkBaseModel):
    """Chemical identifier synonym row (synonyms projection)"""

    type_name: Optional[str] = Field(default=UNSET, alias="typeName")
    """Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)"""

    type_description: Optional[str] = Field(default=UNSET, alias="typeDescription")
    """Description of identifier type"""

    value: Optional[str] = UNSET
    """Chemical identifier value"""

    url: Optional[str] = UNSET
    """The substituted URL for this identifier"""

    projection: Literal["synonyms"] = "synonyms"
    """Projection discriminator identifying this response variant"""


class ChemicalIdentifierSynonymsResponseDict(TypedDict):
    type_name: NotRequired[str]
    type_description: NotRequired[str]
    value: NotRequired[str]
    url: NotRequired[str]
    projection: Literal["synonyms"]
