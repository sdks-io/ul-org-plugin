from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class ChemicalIdentifierFullResponse(SdkBaseModel):
    """Extended chemical identifier data from CIIW chemistry (cichem_views.mv_chemical_identifiers)"""

    id: int
    """Data Platform surrogate key"""

    chemical_id: OptionalNullable[int] = Field(default=UNSET, alias="chemicalId")
    """Database ID for chemical (internal, FK to mv_chemical_compounds.id)"""

    type_name: OptionalNullable[str] = Field(default=UNSET, alias="typeName")
    """Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)"""

    type_description: OptionalNullable[str] = Field(default=UNSET, alias="typeDescription")
    """Description of identifier type"""

    type_sort_order: OptionalNullable[int] = Field(default=UNSET, alias="typeSortOrder")
    """Sort order of identifier type (ascending, lower first)"""

    display_in_header_links: OptionalNullable[bool] = Field(default=UNSET, alias="displayInHeaderLinks")
    """Display value in header links"""

    display_in_synonyms_list: OptionalNullable[bool] = Field(default=UNSET, alias="displayInSynonymsList")
    """Display value in synonyms list"""

    display_as_individual: OptionalNullable[bool] = Field(default=UNSET, alias="displayAsIndividual")
    """Display value as an individual entry in the identifiers widget"""

    value: OptionalNullable[str] = UNSET
    """Chemical identifier value"""

    url: OptionalNullable[str] = UNSET
    """The substituted URL for this identifier"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    projection: Literal["full"] = "full"
    """Projection discriminator identifying this response variant"""


class ChemicalIdentifierFullResponseDict(TypedDict):
    id: int
    chemical_id: NotRequired[int | None]
    type_name: NotRequired[str | None]
    type_description: NotRequired[str | None]
    type_sort_order: NotRequired[int | None]
    display_in_header_links: NotRequired[bool | None]
    display_in_synonyms_list: NotRequired[bool | None]
    display_as_individual: NotRequired[bool | None]
    value: NotRequired[str | None]
    url: NotRequired[str | None]
    export_date: Date
    data_version: str
    projection: Literal["full"]
