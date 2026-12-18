from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class ChemicalSearchStandardResponse(SdkBaseModel):
    """Chemical search row from dp.dp_chemical_search (standard projection)"""

    id: int
    """Data Platform surrogate key"""

    cichem_id: str = Field(alias="cichemId")
    """Formatted checksum string ID for chemical"""

    casrn: str
    """CAS Registry Number of the chemical"""

    smiles: OptionalNullable[str] = UNSET
    """SMILES representation of the compound (nullable)"""

    preferred_name: str = Field(alias="preferredName")
    """Preferred name of the chemical"""

    search_name: OptionalNullable[str] = Field(default=UNSET, alias="searchName")
    """Category of the searchable name or identifier the value belongs to (search_name)"""

    search_value: OptionalNullable[str] = Field(default=UNSET, alias="searchValue")
    """Searchable name or identifier value (search_value) that matched the input"""

    rank: OptionalNullable[int] = UNSET
    """Match ranking of the search value (lower ranks first)"""

    has_structure_image: OptionalNullable[bool] = Field(default=UNSET, alias="hasStructureImage")
    """Whether a structure image is available for the chemical"""


class ChemicalSearchStandardResponseDict(TypedDict):
    id: int
    cichem_id: str
    casrn: str
    smiles: NotRequired[str | None]
    preferred_name: str
    search_name: NotRequired[str | None]
    search_value: NotRequired[str | None]
    rank: NotRequired[int | None]
    has_structure_image: NotRequired[bool | None]
