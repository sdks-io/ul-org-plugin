from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class AssessmentCancerPotencyInVivo(SdkBaseModel):
    """In vivo summary record derived from a cancer potency assessment"""

    source: Optional[str] = UNSET
    """Originator of source data"""

    sub_source: Optional[str] = Field(default=UNSET, alias="subSource")
    """Originator subgroup of source data"""

    response_type: Optional[str] = Field(default=UNSET, alias="responseType")
    """Effect level type"""

    response_type_modifier: Optional[str] = Field(default=UNSET, alias="responseTypeModifier")
    """Effect level subtype"""

    response_type_supercategory: Optional[str] = Field(default=UNSET, alias="responseTypeSupercategory")
    """Categorization of effect level type"""

    response_qualifier: Optional[str] = Field(default=UNSET, alias="responseQualifier")
    """Qualifier on the numeric value"""

    response_value: Optional[float] = Field(default=UNSET, alias="responseValue")
    """Numeric value of the in vivo record"""

    response_units: Optional[str] = Field(default=UNSET, alias="responseUnits")
    """Units of the numeric value"""

    study_type: Optional[str] = Field(default=UNSET, alias="studyType")
    """Study category based on exposure duration"""

    duration_class: Optional[str] = Field(default=UNSET, alias="durationClass")
    """Categorical description of exposure duration"""

    duration_value: Optional[float] = Field(default=UNSET, alias="durationValue")
    """Numeric length of exposure duration"""

    duration_units: Optional[str] = Field(default=UNSET, alias="durationUnits")
    """Units of the numeric exposure duration"""

    species_common: Optional[str] = Field(default=UNSET, alias="speciesCommon")
    """Common name of the studied species"""

    strain: Optional[str] = UNSET
    """Strain of the studied species"""

    sex: Optional[str] = UNSET
    """Sex of the studied species"""

    generation: Optional[str] = UNSET
    """Generation in which the observation was made"""

    exposure_route: Optional[str] = Field(default=UNSET, alias="exposureRoute")
    """Exposure route to the test chemical"""

    exposure_method: Optional[str] = Field(default=UNSET, alias="exposureMethod")
    """Method through which test chemical exposure occurred"""

    vehicle: Optional[str] = UNSET
    """Form or vehicle of test chemical exposure"""

    media: Optional[str] = UNSET
    """Test chemical vehicle"""

    toxicological_effect: Optional[str] = Field(default=UNSET, alias="toxicologicalEffect")
    """Treatment-related effect observed within the study group"""

    test_type: Optional[str] = Field(default=UNSET, alias="testType")
    """A flag of whether the record represents data from an experimental study"""

    study_group: Optional[str] = Field(default=UNSET, alias="studyGroup")
    """A group of records within a source that are from the same study"""

    citation: Optional[str] = UNSET
    """Long form of the reference"""

    doi: Optional[str] = UNSET
    """The reference Digital Object Identifier"""

    test_guideline: Optional[str] = Field(default=UNSET, alias="testGuideline")
    """Study guideline reported by the data source for the record"""

    tamdb_id: Optional[int] = Field(default=UNSET, alias="tamdbId")
    """Autoincremented database identifier for a unique ToxValDB record"""

    source_url: Optional[str] = Field(default=UNSET, alias="sourceUrl")
    """URL for the source"""

    subsource_url: Optional[str] = Field(default=UNSET, alias="subsourceUrl")
    """URL for the subsource"""

    stored_source_record: Optional[str] = Field(default=UNSET, alias="storedSourceRecord")
    """Clowder document link"""

    exposure_age: Optional[str] = Field(default=UNSET, alias="exposureAge")
    """Age at exposure"""

    exposure_age_units: Optional[str] = Field(default=UNSET, alias="exposureAgeUnits")
    """Units of the exposure age"""

    study_year: Optional[str] = Field(default=UNSET, alias="studyYear")
    """The year in which the observation was made"""

    population: Optional[str] = UNSET
    """Population"""

    key_finding: Optional[str] = Field(default=UNSET, alias="keyFinding")
    """Key finding"""

    limit_test: Optional[str] = Field(default=UNSET, alias="limitTest")
    """Limit test flag"""

    doses_tested: Optional[str] = Field(default=UNSET, alias="dosesTested")
    """Doses tested"""

    dose_frequency: Optional[str] = Field(default=UNSET, alias="doseFrequency")
    """Dose frequency"""

    number_individuals_per_sex_per_dose: Optional[str] = Field(default=UNSET, alias="numberIndividualsPerSexPerDose")
    """Number of individuals per sex per dose"""

    outcome_lifestage: Optional[str] = Field(default=UNSET, alias="outcomeLifestage")
    """Outcome lifestage"""

    organ_system: Optional[str] = Field(default=UNSET, alias="organSystem")
    """Organ system"""

    reliability_score: Optional[str] = Field(default=UNSET, alias="reliabilityScore")
    """Reliability score"""

    chemical_form: Optional[str] = Field(default=UNSET, alias="chemicalForm")
    """Chemical form"""

    application_site: Optional[str] = Field(default=UNSET, alias="applicationSite")
    """Application site"""

    skin_preparation: Optional[str] = Field(default=UNSET, alias="skinPreparation")
    """Skin preparation"""

    clipped_fur: Optional[str] = Field(default=UNSET, alias="clippedFur")
    """Clipped fur flag"""

    coverage_area: Optional[str] = Field(default=UNSET, alias="coverageArea")
    """Coverage area"""

    coverage_area_units: Optional[str] = Field(default=UNSET, alias="coverageAreaUnits")
    """Units of the coverage area"""

    applied_dose: Optional[str] = Field(default=UNSET, alias="appliedDose")
    """Applied dose"""

    applied_dose_units: Optional[str] = Field(default=UNSET, alias="appliedDoseUnits")
    """Units of the applied dose"""

    concentration: Optional[str] = UNSET
    """Concentration"""

    concentration_units: Optional[str] = Field(default=UNSET, alias="concentrationUnits")
    """Units of the concentration"""

    exposure_duration_per_application: Optional[str] = Field(default=UNSET, alias="exposureDurationPerApplication")
    """Exposure duration per application"""

    exposure_duration_per_application_units: Optional[str] = Field(
        default=UNSET, alias="exposureDurationPerApplicationUnits"
    )
    """Units of the exposure duration per application"""

    chemical_phase: Optional[str] = Field(default=UNSET, alias="chemicalPhase")
    """Chemical phase"""

    particle_diameter: Optional[str] = Field(default=UNSET, alias="particleDiameter")
    """Particle diameter"""

    particle_diameter_units: Optional[str] = Field(default=UNSET, alias="particleDiameterUnits")
    """Units of the particle diameter"""

    injection_site: Optional[str] = Field(default=UNSET, alias="injectionSite")
    """Injection site"""

    injection_volume: Optional[str] = Field(default=UNSET, alias="injectionVolume")
    """Injection volume"""

    injection_volume_units: Optional[str] = Field(default=UNSET, alias="injectionVolumeUnits")
    """Units of the injection volume"""

    assay_family: Optional[str] = Field(default=UNSET, alias="assayFamily")
    """Assay family"""


class AssessmentCancerPotencyInVivoDict(TypedDict):
    source: NotRequired[str]
    sub_source: NotRequired[str]
    response_type: NotRequired[str]
    response_type_modifier: NotRequired[str]
    response_type_supercategory: NotRequired[str]
    response_qualifier: NotRequired[str]
    response_value: NotRequired[float]
    response_units: NotRequired[str]
    study_type: NotRequired[str]
    duration_class: NotRequired[str]
    duration_value: NotRequired[float]
    duration_units: NotRequired[str]
    species_common: NotRequired[str]
    strain: NotRequired[str]
    sex: NotRequired[str]
    generation: NotRequired[str]
    exposure_route: NotRequired[str]
    exposure_method: NotRequired[str]
    vehicle: NotRequired[str]
    media: NotRequired[str]
    toxicological_effect: NotRequired[str]
    test_type: NotRequired[str]
    study_group: NotRequired[str]
    citation: NotRequired[str]
    doi: NotRequired[str]
    test_guideline: NotRequired[str]
    tamdb_id: NotRequired[int]
    source_url: NotRequired[str]
    subsource_url: NotRequired[str]
    stored_source_record: NotRequired[str]
    exposure_age: NotRequired[str]
    exposure_age_units: NotRequired[str]
    study_year: NotRequired[str]
    population: NotRequired[str]
    key_finding: NotRequired[str]
    limit_test: NotRequired[str]
    doses_tested: NotRequired[str]
    dose_frequency: NotRequired[str]
    number_individuals_per_sex_per_dose: NotRequired[str]
    outcome_lifestage: NotRequired[str]
    organ_system: NotRequired[str]
    reliability_score: NotRequired[str]
    chemical_form: NotRequired[str]
    application_site: NotRequired[str]
    skin_preparation: NotRequired[str]
    clipped_fur: NotRequired[str]
    coverage_area: NotRequired[str]
    coverage_area_units: NotRequired[str]
    applied_dose: NotRequired[str]
    applied_dose_units: NotRequired[str]
    concentration: NotRequired[str]
    concentration_units: NotRequired[str]
    exposure_duration_per_application: NotRequired[str]
    exposure_duration_per_application_units: NotRequired[str]
    chemical_phase: NotRequired[str]
    particle_diameter: NotRequired[str]
    particle_diameter_units: NotRequired[str]
    injection_site: NotRequired[str]
    injection_volume: NotRequired[str]
    injection_volume_units: NotRequired[str]
    assay_family: NotRequired[str]
