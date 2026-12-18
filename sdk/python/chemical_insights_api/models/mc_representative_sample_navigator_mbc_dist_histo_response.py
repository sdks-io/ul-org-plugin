from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class McRepresentativeSampleNavigatorMbcDistHistoResponse(SdkBaseModel):
    """Cipher mBC distribution histogram projection: active-hit assay endpoint name and AC50 potency."""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    """Name of the assay component endpoint (aeid)"""

    ac50: OptionalNullable[float] = UNSET
    """Half-maximal activity concentration, AC50 (uM)"""


class McRepresentativeSampleNavigatorMbcDistHistoResponseDict(TypedDict):
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    assay_component_endpoint_name: NotRequired[str | None]
    ac50: NotRequired[float | None]
