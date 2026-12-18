from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class AssayListSummaryResponse(SdkBaseModel):
    """Curated assay lists with member endpoints (aeid) and endpoint counts."""

    id: int
    """Surrogate bigint row key for this materialized view (ROW_NUMBER)"""

    assay_list_id: OptionalNullable[int] = Field(default=UNSET, alias="assayListId")
    """invitrodb assay list (collection) id"""

    name: OptionalNullable[str] = UNSET
    """Assay collection (list) name"""

    description: OptionalNullable[str] = UNSET
    """Assay collection (list) description"""

    aeid: OptionalNullable[int] = UNSET
    """invitrodb assay endpoint id (aeid)"""

    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    """Number of assay endpoints defined in the collection"""


class AssayListSummaryResponseDict(TypedDict):
    id: int
    assay_list_id: NotRequired[int | None]
    name: NotRequired[str | None]
    description: NotRequired[str | None]
    aeid: NotRequired[int | None]
    n_assay_endpoints_in_list: NotRequired[int | None]
