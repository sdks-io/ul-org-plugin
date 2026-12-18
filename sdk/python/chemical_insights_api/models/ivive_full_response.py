from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class IviveFullResponse(SdkBaseModel):
    """IVIVE factors predicted with HTTK (including metadata)."""

    cichem_id: str = Field(alias="cichemId")
    """Internal chemical identifier used by Chemical Insights."""

    reference: OptionalNullable[str] = UNSET
    """Citation text for the reference for the IVIVE data."""

    pmid: OptionalNullable[str] = UNSET
    """PubMed ID (PMID) of the reference for the IVIVE data, if available."""

    doi: OptionalNullable[str] = UNSET
    """Digital Object Identifier (DOI) of the reference for the IVIVE data, if available."""

    model: OptionalNullable[str] = UNSET
    """Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss)."""

    model_ref_doi: OptionalNullable[str] = Field(default=UNSET, alias="modelRefDoi")
    """Digital Object Identifier (DOI) of the reference describing the model, if available."""

    model_ref_pmid: OptionalNullable[str] = Field(default=UNSET, alias="modelRefPmid")
    """PubMed ID (PMID) of the reference describing the model, if available."""

    model_ref: OptionalNullable[str] = Field(default=UNSET, alias="modelRef")
    """Citation text for the reference describing the model."""

    cohort_percentile: OptionalNullable[str] = Field(default=UNSET, alias="cohortPercentile")
    """Percentile of the population represented by this cohort/simulation."""

    cohort_species: OptionalNullable[str] = Field(default=UNSET, alias="cohortSpecies")
    """Species represented by the cohort (e.g. human, rat)."""

    cohort_source: OptionalNullable[str] = Field(default=UNSET, alias="cohortSource")
    """Source of the population data used to build the cohort."""

    cohort_description: OptionalNullable[str] = Field(default=UNSET, alias="cohortDescription")
    """Free-text description of the cohort."""

    route_description: OptionalNullable[str] = Field(default=UNSET, alias="routeDescription")
    """Description of the route of exposure (e.g. oral, dermal, inhalation)."""

    route_units: OptionalNullable[str] = Field(default=UNSET, alias="routeUnits")
    """Units of the unit exposure magnitude (e.g. mg/kg/day, ppm)."""

    route_magnitude: OptionalNullable[float] = Field(default=UNSET, alias="routeMagnitude")
    """Magnitude of the unit exposure used for the Css calculation."""

    ivive_parameter: OptionalNullable[str] = Field(default=UNSET, alias="iviveParameter")
    """Description of the predicted parameter (e.g. Css)."""

    ivive_type: OptionalNullable[str] = Field(default=UNSET, alias="iviveType")
    """Whether the value is a measurement or a prediction."""

    ivive_value: OptionalNullable[float] = Field(default=UNSET, alias="iviveValue")
    """Value of the parameter."""

    invivoforal: OptionalNullable[bool] = UNSET
    """Whether an in vivo measured oral bioavailability (Foral) was used for this calculation."""

    httkbasis: OptionalNullable[str] = UNSET
    """Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix."""

    ivive_units: OptionalNullable[str] = Field(default=UNSET, alias="iviveUnits")
    """Units of the parameter value."""

    ivive_species: OptionalNullable[str] = Field(default=UNSET, alias="iviveSpecies")
    """Species for which the prediction was made."""

    datasourcespecies: OptionalNullable[str] = UNSET
    """Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse)."""

    export_date: Date = Field(alias="exportDate")
    """Date this materialized view was refreshed/exported."""

    data_version: str = Field(alias="dataVersion")
    """Semantic version of the data contract for this materialized view."""

    cohort_uncertainty: OptionalNullable[bool] = Field(default=UNSET, alias="cohortUncertainty")
    """Whether the Monte Carlo simulation includes measurement uncertainty."""

    cohort_variability: OptionalNullable[bool] = Field(default=UNSET, alias="cohortVariability")
    """Whether the Monte Carlo simulation includes biological variability."""

    route: OptionalNullable[str] = UNSET
    """Route of exposure (e.g. oral, dermal, inhalation)."""


class IviveFullResponseDict(TypedDict):
    cichem_id: str
    reference: NotRequired[str | None]
    pmid: NotRequired[str | None]
    doi: NotRequired[str | None]
    model: NotRequired[str | None]
    model_ref_doi: NotRequired[str | None]
    model_ref_pmid: NotRequired[str | None]
    model_ref: NotRequired[str | None]
    cohort_percentile: NotRequired[str | None]
    cohort_species: NotRequired[str | None]
    cohort_source: NotRequired[str | None]
    cohort_description: NotRequired[str | None]
    route_description: NotRequired[str | None]
    route_units: NotRequired[str | None]
    route_magnitude: NotRequired[float | None]
    ivive_parameter: NotRequired[str | None]
    ivive_type: NotRequired[str | None]
    ivive_value: NotRequired[float | None]
    invivoforal: NotRequired[bool | None]
    httkbasis: NotRequired[str | None]
    ivive_units: NotRequired[str | None]
    ivive_species: NotRequired[str | None]
    datasourcespecies: NotRequired[str | None]
    export_date: Date
    data_version: str
    cohort_uncertainty: NotRequired[bool | None]
    cohort_variability: NotRequired[bool | None]
    route: NotRequired[str | None]
