from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class BioactivityAssayListNavigatorPotencyAssayListResponse(SdkBaseModel):
    """Compact potency-by-assay-list navigator view: representative-sample, high-confidence active hits (hitc >= 0.9)
    with AC50/cytotoxicity potency and their log10 values."""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    """Assay collection (list) name"""

    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    """Name of the assay component endpoint (aeid)"""

    ac50: OptionalNullable[float] = UNSET
    """Half-maximal activity concentration, AC50 (uM)"""

    log10_ac50: OptionalNullable[float] = Field(default=UNSET, alias="log10Ac50")
    """Log10 of the AC50 concentration"""

    cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianUm")
    """Cytotoxicity burst median concentration (uM)"""

    log10_cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="log10CytotoxMedianUm")
    """Log10 of the median cytotoxicity burst concentration"""


class BioactivityAssayListNavigatorPotencyAssayListResponseDict(TypedDict):
    cichem_id: str
    assay_list_name: NotRequired[str | None]
    assay_component_endpoint_name: NotRequired[str | None]
    ac50: NotRequired[float | None]
    log10_ac50: NotRequired[float | None]
    cytotox_median_um: NotRequired[float | None]
    log10_cytotox_median_um: NotRequired[float | None]
