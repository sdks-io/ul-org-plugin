from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class InVivoSummaryProjectionResponse(SdkBaseModel):
    """In vivo summary record - filtered projection (human, dose-response, endocrine-screening, mortality-response)"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date when data was exported from database version"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    dtxsid: str
    """DSSTox generic substance ID"""

    source: OptionalNullable[str] = UNSET
    """Originator of source data"""

    sub_source: OptionalNullable[str] = Field(default=UNSET, alias="subSource")
    """Originator subgroup of source data"""

    response_type: OptionalNullable[str] = Field(default=UNSET, alias="responseType")
    """Effect level type"""

    response_type_modifier: OptionalNullable[str] = Field(default=UNSET, alias="responseTypeModifier")
    """Effect level subtype"""

    response_type_supercategory: OptionalNullable[str] = Field(default=UNSET, alias="responseTypeSupercategory")
    """Categorization of effect level type"""

    response_qualifier: OptionalNullable[str] = Field(default=UNSET, alias="responseQualifier")
    """Qualifier on the numeric value"""

    response_value: OptionalNullable[float] = Field(default=UNSET, alias="responseValue")
    """Numeric value of the record, corresponding to the toxval_type"""

    response_units: OptionalNullable[str] = Field(default=UNSET, alias="responseUnits")
    """Units of the numeric value"""

    study_type: OptionalNullable[str] = Field(default=UNSET, alias="studyType")
    """Study category based on exposure duration"""

    duration_class: OptionalNullable[str] = Field(default=UNSET, alias="durationClass")
    """Categorical description of exposure duration"""

    duration_value: OptionalNullable[float] = Field(default=UNSET, alias="durationValue")
    """Numeric length of exposure duration"""

    duration_units: OptionalNullable[str] = Field(default=UNSET, alias="durationUnits")
    """Units of the numeric exposure duration"""

    species_common: OptionalNullable[str] = Field(default=UNSET, alias="speciesCommon")
    """Common name of the studied species"""

    strain: OptionalNullable[str] = UNSET
    """Strain of the studied species"""

    sex: OptionalNullable[str] = UNSET
    """Sex of the studied species"""

    generation: OptionalNullable[str] = UNSET
    """Generation in which the observation was made"""

    exposure_lifestage: OptionalNullable[str] = Field(default=UNSET, alias="exposureLifestage")
    """Lifestage in which the observation was made"""

    exposure_route: OptionalNullable[str] = Field(default=UNSET, alias="exposureRoute")
    """Exposure route to the test chemical"""

    exposure_method: OptionalNullable[str] = Field(default=UNSET, alias="exposureMethod")
    """Method through which test chemical exposure occurred"""

    vehicle: OptionalNullable[str] = UNSET
    """Form or vehicle of test chemical exposure"""

    media: OptionalNullable[str] = UNSET
    """Test chemical vehicle"""

    toxicological_effect: OptionalNullable[str] = Field(default=UNSET, alias="toxicologicalEffect")
    """Treatment-related effect observed within the study group"""

    test_type: OptionalNullable[str] = Field(default=UNSET, alias="testType")
    """A flag of whether the record represents data from an experimental study for the test chemical"""

    study_group: OptionalNullable[str] = Field(default=UNSET, alias="studyGroup")
    """A group of records within a source from the same study"""

    citation: OptionalNullable[str] = UNSET
    """Long form of the reference"""

    doi: OptionalNullable[str] = UNSET
    """The reference Digital Object Identifier"""

    report_year: OptionalNullable[str] = Field(default=UNSET, alias="reportYear")
    """Report year"""

    test_guideline: OptionalNullable[str] = Field(default=UNSET, alias="testGuideline")
    """Study guideline reported by the data source for the record"""

    source_hash: OptionalNullable[str] = Field(default=UNSET, alias="sourceHash")
    """Unique identifier for a record based on select record field values"""

    source_url: OptionalNullable[str] = Field(default=UNSET, alias="sourceUrl")
    """URL for the source"""

    subsource_url: OptionalNullable[str] = Field(default=UNSET, alias="subsourceUrl")
    """URL for the subsource"""

    stored_source_record: OptionalNullable[str] = Field(default=UNSET, alias="storedSourceRecord")
    """Clowder document link"""

    record_source_level: OptionalNullable[str] = Field(default=UNSET, alias="recordSourceLevel")
    """Tag for if the document is where the record was extracted or an additional reference document"""

    exposure_age: OptionalNullable[str] = Field(default=UNSET, alias="exposureAge")
    """Age at exposure (informational)"""

    exposure_age_units: OptionalNullable[str] = Field(default=UNSET, alias="exposureAgeUnits")
    """Units of exposure age (informational)"""

    study_year: OptionalNullable[str] = Field(default=UNSET, alias="studyYear")
    """The year in which the observation was made"""

    population: OptionalNullable[str] = UNSET
    """Study population (informational)"""

    key_finding: OptionalNullable[str] = Field(default=UNSET, alias="keyFinding")
    """Key finding (informational)"""

    limit_test: OptionalNullable[str] = Field(default=UNSET, alias="limitTest")
    """Limit test indicator (informational)"""

    doses_tested: OptionalNullable[str] = Field(default=UNSET, alias="dosesTested")
    """Doses tested (informational)"""

    dose_frequency: OptionalNullable[str] = Field(default=UNSET, alias="doseFrequency")
    """Dose frequency (informational)"""

    number_individuals_per_sex_per_dose: OptionalNullable[str] = Field(
        default=UNSET, alias="numberIndividualsPerSexPerDose"
    )
    """Number of individuals per sex per dose (informational)"""

    outcome_lifestage: OptionalNullable[str] = Field(default=UNSET, alias="outcomeLifestage")
    """Outcome lifestage (informational)"""

    organ_system: OptionalNullable[str] = Field(default=UNSET, alias="organSystem")
    """Organ system (informational)"""

    reliability_score: OptionalNullable[str] = Field(default=UNSET, alias="reliabilityScore")
    """Reliability score (informational)"""

    chemical_form: OptionalNullable[str] = Field(default=UNSET, alias="chemicalForm")
    """Chemical form (informational)"""

    application_site: OptionalNullable[str] = Field(default=UNSET, alias="applicationSite")
    """Application site (informational)"""

    skin_preparation: OptionalNullable[str] = Field(default=UNSET, alias="skinPreparation")
    """Skin preparation (informational)"""

    clipped_fur: OptionalNullable[str] = Field(default=UNSET, alias="clippedFur")
    """Clipped fur (informational)"""

    coverage_area: OptionalNullable[str] = Field(default=UNSET, alias="coverageArea")
    """Coverage area (informational)"""

    coverage_area_units: OptionalNullable[str] = Field(default=UNSET, alias="coverageAreaUnits")
    """Coverage area units (informational)"""

    applied_dose: OptionalNullable[str] = Field(default=UNSET, alias="appliedDose")
    """Applied dose (informational)"""

    applied_dose_units: OptionalNullable[str] = Field(default=UNSET, alias="appliedDoseUnits")
    """Applied dose units (informational)"""

    concentration: OptionalNullable[str] = UNSET
    """Concentration (informational)"""

    concentration_units: OptionalNullable[str] = Field(default=UNSET, alias="concentrationUnits")
    """Concentration units (informational)"""

    exposure_duration_per_application: OptionalNullable[str] = Field(
        default=UNSET, alias="exposureDurationPerApplication"
    )
    """Exposure duration per application (informational)"""

    exposure_duration_per_application_units: OptionalNullable[str] = Field(
        default=UNSET, alias="exposureDurationPerApplicationUnits"
    )
    """Exposure duration per application units (informational)"""

    chemical_phase: OptionalNullable[str] = Field(default=UNSET, alias="chemicalPhase")
    """Chemical phase (informational)"""

    particle_diameter: OptionalNullable[str] = Field(default=UNSET, alias="particleDiameter")
    """Particle diameter (informational)"""

    particle_diameter_units: OptionalNullable[str] = Field(default=UNSET, alias="particleDiameterUnits")
    """Particle diameter units (informational)"""

    injection_site: OptionalNullable[str] = Field(default=UNSET, alias="injectionSite")
    """Injection site (informational)"""

    injection_volume: OptionalNullable[str] = Field(default=UNSET, alias="injectionVolume")
    """Injection volume (informational)"""

    injection_volume_units: OptionalNullable[str] = Field(default=UNSET, alias="injectionVolumeUnits")
    """Injection volume units (informational)"""

    id: int
    """Autoincrement unique record identifier column"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

    tamdb_id: OptionalNullable[int] = Field(default=UNSET, alias="tamdbId")
    """Autoincremented database identifier for a unique ToxValDB (tamdb) record"""

    assay_family: OptionalNullable[str] = Field(default=UNSET, alias="assayFamily")
    """Assay family classification"""

    response_type_adjustment: OptionalNullable[str] = Field(default=UNSET, alias="responseTypeAdjustment")
    """Adjustment applied to the response type classification"""

    response_type_category: OptionalNullable[str] = Field(default=UNSET, alias="responseTypeCategory")
    """Category of the response type"""

    duration_days: OptionalNullable[float] = Field(default=UNSET, alias="durationDays")
    """Exposure duration expressed in days"""


class InVivoSummaryProjectionResponseDict(TypedDict):
    export_date: RFC3339DateTime
    data_version: str
    dtxsid: str
    source: NotRequired[str | None]
    sub_source: NotRequired[str | None]
    response_type: NotRequired[str | None]
    response_type_modifier: NotRequired[str | None]
    response_type_supercategory: NotRequired[str | None]
    response_qualifier: NotRequired[str | None]
    response_value: NotRequired[float | None]
    response_units: NotRequired[str | None]
    study_type: NotRequired[str | None]
    duration_class: NotRequired[str | None]
    duration_value: NotRequired[float | None]
    duration_units: NotRequired[str | None]
    species_common: NotRequired[str | None]
    strain: NotRequired[str | None]
    sex: NotRequired[str | None]
    generation: NotRequired[str | None]
    exposure_lifestage: NotRequired[str | None]
    exposure_route: NotRequired[str | None]
    exposure_method: NotRequired[str | None]
    vehicle: NotRequired[str | None]
    media: NotRequired[str | None]
    toxicological_effect: NotRequired[str | None]
    test_type: NotRequired[str | None]
    study_group: NotRequired[str | None]
    citation: NotRequired[str | None]
    doi: NotRequired[str | None]
    report_year: NotRequired[str | None]
    test_guideline: NotRequired[str | None]
    source_hash: NotRequired[str | None]
    source_url: NotRequired[str | None]
    subsource_url: NotRequired[str | None]
    stored_source_record: NotRequired[str | None]
    record_source_level: NotRequired[str | None]
    exposure_age: NotRequired[str | None]
    exposure_age_units: NotRequired[str | None]
    study_year: NotRequired[str | None]
    population: NotRequired[str | None]
    key_finding: NotRequired[str | None]
    limit_test: NotRequired[str | None]
    doses_tested: NotRequired[str | None]
    dose_frequency: NotRequired[str | None]
    number_individuals_per_sex_per_dose: NotRequired[str | None]
    outcome_lifestage: NotRequired[str | None]
    organ_system: NotRequired[str | None]
    reliability_score: NotRequired[str | None]
    chemical_form: NotRequired[str | None]
    application_site: NotRequired[str | None]
    skin_preparation: NotRequired[str | None]
    clipped_fur: NotRequired[str | None]
    coverage_area: NotRequired[str | None]
    coverage_area_units: NotRequired[str | None]
    applied_dose: NotRequired[str | None]
    applied_dose_units: NotRequired[str | None]
    concentration: NotRequired[str | None]
    concentration_units: NotRequired[str | None]
    exposure_duration_per_application: NotRequired[str | None]
    exposure_duration_per_application_units: NotRequired[str | None]
    chemical_phase: NotRequired[str | None]
    particle_diameter: NotRequired[str | None]
    particle_diameter_units: NotRequired[str | None]
    injection_site: NotRequired[str | None]
    injection_volume: NotRequired[str | None]
    injection_volume_units: NotRequired[str | None]
    id: int
    cichem_id: str
    tamdb_id: NotRequired[int | None]
    assay_family: NotRequired[str | None]
    response_type_adjustment: NotRequired[str | None]
    response_type_category: NotRequired[str | None]
    duration_days: NotRequired[float | None]
