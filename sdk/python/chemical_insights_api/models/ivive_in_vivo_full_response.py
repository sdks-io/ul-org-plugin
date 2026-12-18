from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class IviveInVivoFullResponse(SdkBaseModel):
    """In vivo experimental measurements of toxicokinetic properties (including metadata)."""

    cichem_id: str = Field(alias="cichemId")
    """Internal chemical identifier used by Chemical Insights."""

    invivo_parameter: OptionalNullable[str] = Field(default=UNSET, alias="invivoParameter")
    """Description of the toxicokinetic parameter (e.g. half-life, total clearance)."""

    invivo_value: OptionalNullable[float] = Field(default=UNSET, alias="invivoValue")
    """Value of the parameter."""

    invivo_species: OptionalNullable[str] = Field(default=UNSET, alias="invivoSpecies")
    """Species from which the data were derived (e.g. human, rat, mouse)."""

    invivo_units: OptionalNullable[str] = Field(default=UNSET, alias="invivoUnits")
    """Units of the parameter value."""

    doi: OptionalNullable[str] = UNSET
    """Digital Object Identifier (DOI) of the reference, if available."""

    pmid: OptionalNullable[str] = UNSET
    """PubMed ID (PMID) of the reference, if available."""

    reference: OptionalNullable[str] = UNSET
    """Citation text for the reference."""

    export_date: Date = Field(alias="exportDate")
    """Date this materialized view was refreshed/exported."""

    data_version: str = Field(alias="dataVersion")
    """Semantic version of the data contract for this materialized view."""


class IviveInVivoFullResponseDict(TypedDict):
    cichem_id: str
    invivo_parameter: NotRequired[str | None]
    invivo_value: NotRequired[float | None]
    invivo_species: NotRequired[str | None]
    invivo_units: NotRequired[str | None]
    doi: NotRequired[str | None]
    pmid: NotRequired[str | None]
    reference: NotRequired[str | None]
    export_date: Date
    data_version: str
