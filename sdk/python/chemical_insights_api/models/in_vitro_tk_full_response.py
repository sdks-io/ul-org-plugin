from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class InVitroTkFullResponse(SdkBaseModel):
    """In vitro measurements of toxicokinetic properties (including metadata)."""

    cichem_id: str = Field(alias="cichemId")
    """Internal chemical identifier used by Chemical Insights."""

    reference: OptionalNullable[str] = UNSET
    """Citation text for the reference for the in vitro data."""

    pmid: OptionalNullable[str] = UNSET
    """PubMed ID (PMID) of the reference for the in vitro data, if available."""

    doi: OptionalNullable[str] = UNSET
    """Digital Object Identifier (DOI) of the reference for the in vitro data, if available."""

    invitrotk_parameter: OptionalNullable[str] = Field(default=UNSET, alias="invitrotkParameter")
    """Description of the parameter (e.g. Clint, fup, Caco-2 permeability)."""

    invitrotk_type: OptionalNullable[str] = Field(default=UNSET, alias="invitrotkType")
    """Whether the value is a measurement or a prediction."""

    invitrotk_value: OptionalNullable[float] = Field(default=UNSET, alias="invitrotkValue")
    """Value of the parameter."""

    units: OptionalNullable[str] = UNSET
    """Units of the parameter value."""

    species: OptionalNullable[str] = UNSET
    """Species for which the measurement was made."""

    export_date: Date = Field(alias="exportDate")
    """Date this materialized view was refreshed/exported."""

    data_version: str = Field(alias="dataVersion")
    """Semantic version of the data contract for this materialized view."""


class InVitroTkFullResponseDict(TypedDict):
    cichem_id: str
    reference: NotRequired[str | None]
    pmid: NotRequired[str | None]
    doi: NotRequired[str | None]
    invitrotk_parameter: NotRequired[str | None]
    invitrotk_type: NotRequired[str | None]
    invitrotk_value: NotRequired[float | None]
    units: NotRequired[str | None]
    species: NotRequired[str | None]
    export_date: Date
    data_version: str
