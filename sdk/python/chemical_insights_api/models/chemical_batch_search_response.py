from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, OptionalNullable, SdkBaseModel


class ChemicalBatchSearchResponse(SdkBaseModel):
    """One row of a batch chemical search, one per submitted input value; unmatched inputs carry suggestions and a
    no-match message"""

    id: OptionalNullable[int] = UNSET
    """Data Platform surrogate key of the matched search row"""

    cichem_id: OptionalNullable[str] = Field(default=UNSET, alias="cichemId")
    """Formatted checksum string ID for chemical"""

    casrn: OptionalNullable[str] = UNSET
    """CAS Registry Number of the chemical"""

    smiles: OptionalNullable[str] = UNSET
    """SMILES representation of the compound"""

    preferred_name: OptionalNullable[str] = Field(default=UNSET, alias="preferredName")
    """Preferred name of the chemical"""

    search_name: OptionalNullable[str] = Field(default=UNSET, alias="searchName")
    """Category of the searchable name or identifier the value belongs to; null for unmatched rows"""

    search_value: OptionalNullable[str] = Field(default=UNSET, alias="searchValue")
    """Searchable name or identifier value that matched the input; null for unmatched rows"""

    is_duplicate: Optional[bool] = Field(default=UNSET, alias="isDuplicate")
    """Whether this nonblank cichemId was already returned earlier in this batch"""

    search_msg: Optional[str] = Field(default=UNSET, alias="searchMsg")
    """Existing no-match messages joined by a space; empty for matched rows"""

    suggestions: Optional[list[str]] = UNSET
    """Suggestions for unmatched input; empty for matched rows"""


class ChemicalBatchSearchResponseDict(TypedDict):
    id: NotRequired[int | None]
    cichem_id: NotRequired[str | None]
    casrn: NotRequired[str | None]
    smiles: NotRequired[str | None]
    preferred_name: NotRequired[str | None]
    search_name: NotRequired[str | None]
    search_value: NotRequired[str | None]
    is_duplicate: NotRequired[bool]
    search_msg: NotRequired[str]
    suggestions: NotRequired[list[str]]
