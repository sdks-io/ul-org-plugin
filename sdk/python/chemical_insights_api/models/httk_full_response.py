from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class HttkFullResponse(SdkBaseModel):
    """Toxicokinetic parameters predicted using HTTK models (including metadata)."""

    id: int
    """Surrogate row identifier for the materialized view."""

    cichem_id: str = Field(alias="cichemId")
    """Internal chemical identifier used by Chemical Insights."""

    httk_parameter: OptionalNullable[str] = Field(default=UNSET, alias="httkParameter")
    """Description of the toxicokinetic parameter (e.g. half-life, total clearance)."""

    httk_value: OptionalNullable[str] = Field(default=UNSET, alias="httkValue")
    """Value of the parameter."""

    units: OptionalNullable[str] = UNSET
    """Units of the parameter value."""

    httk_species: OptionalNullable[str] = Field(default=UNSET, alias="httkSpecies")
    """Species for which the prediction was made."""

    datasourcespecies: OptionalNullable[str] = UNSET
    """Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse)."""

    httk_ref_doi: OptionalNullable[str] = Field(default=UNSET, alias="httkRefDoi")
    """Digital Object Identifier (DOI) of the reference for the HTTK data, if available."""

    httk_ref_pid: OptionalNullable[str] = Field(default=UNSET, alias="httkRefPid")
    """PubMed ID (PMID) of the reference for the HTTK data, if available."""

    httk_reference: OptionalNullable[str] = Field(default=UNSET, alias="httkReference")
    """Citation text for the reference for the HTTK data."""

    model: OptionalNullable[str] = UNSET
    """Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss)."""

    model_ref_doi: OptionalNullable[str] = Field(default=UNSET, alias="modelRefDoi")
    """Digital Object Identifier (DOI) of the reference describing the model, if available."""

    model_ref_pmid: OptionalNullable[str] = Field(default=UNSET, alias="modelRefPmid")
    """PubMed ID (PMID) of the reference describing the model, if available."""

    model_ref: OptionalNullable[str] = Field(default=UNSET, alias="modelRef")
    """Citation text for the reference describing the model."""

    percentile: OptionalNullable[str] = UNSET
    """Percentile of the population represented by this cohort/simulation."""

    cohort_species: OptionalNullable[str] = Field(default=UNSET, alias="cohortSpecies")
    """Species represented by the cohort (e.g. human, rat)."""

    cohort_source: OptionalNullable[str] = Field(default=UNSET, alias="cohortSource")
    """Source of the population data used to build the cohort."""

    description: OptionalNullable[str] = UNSET
    """Free-text description of the cohort."""

    uncertainty: OptionalNullable[bool] = UNSET
    """Whether the Monte Carlo simulation includes measurement uncertainty."""

    variability: OptionalNullable[bool] = UNSET
    """Whether the Monte Carlo simulation includes biological variability."""

    export_date: Date = Field(alias="exportDate")
    """Date this materialized view was refreshed/exported."""

    data_version: str = Field(alias="dataVersion")
    """Semantic version of the data contract for this materialized view."""


class HttkFullResponseDict(TypedDict):
    id: int
    cichem_id: str
    httk_parameter: NotRequired[str | None]
    httk_value: NotRequired[str | None]
    units: NotRequired[str | None]
    httk_species: NotRequired[str | None]
    datasourcespecies: NotRequired[str | None]
    httk_ref_doi: NotRequired[str | None]
    httk_ref_pid: NotRequired[str | None]
    httk_reference: NotRequired[str | None]
    model: NotRequired[str | None]
    model_ref_doi: NotRequired[str | None]
    model_ref_pmid: NotRequired[str | None]
    model_ref: NotRequired[str | None]
    percentile: NotRequired[str | None]
    cohort_species: NotRequired[str | None]
    cohort_source: NotRequired[str | None]
    description: NotRequired[str | None]
    uncertainty: NotRequired[bool | None]
    variability: NotRequired[bool | None]
    export_date: Date
    data_version: str
