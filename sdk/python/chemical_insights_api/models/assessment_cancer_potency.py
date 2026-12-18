from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel
from .assessment_cancer_potency_in_vivo import AssessmentCancerPotencyInVivo, AssessmentCancerPotencyInVivoDict


class AssessmentCancerPotency(SdkBaseModel):
    """Cancer potency assessment record with its derived in vivo summary records for the cancer potency projection"""

    id: int
    """Autoincrement unique record identifier column"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

    dtxsid: str
    """DSSTox generic substance ID"""

    source: OptionalNullable[str] = UNSET
    """Originator of source data"""

    sub_source: OptionalNullable[str] = Field(default=UNSET, alias="subSource")
    """Originator subgroup of source data"""

    assessment_value_name_full: OptionalNullable[str] = Field(default=UNSET, alias="assessmentValueNameFull")
    """Assessment value name full"""

    assessment_value_name_abbreviated: OptionalNullable[str] = Field(
        default=UNSET, alias="assessmentValueNameAbbreviated"
    )
    """Effect level type"""

    assessment_value_details: OptionalNullable[str] = Field(default=UNSET, alias="assessmentValueDetails")
    """Effect level subtype"""

    assessment_value_name_adjustment: OptionalNullable[str] = Field(
        default=UNSET, alias="assessmentValueNameAdjustment"
    )
    """Adjustment applied to the assessment value name"""

    assessment_value_name_category: OptionalNullable[str] = Field(default=UNSET, alias="assessmentValueNameCategory")
    """Category of the assessment value name"""

    assessment_value_type: OptionalNullable[str] = Field(default=UNSET, alias="assessmentValueType")
    """Assessment value type"""

    assessment_value: OptionalNullable[float] = Field(default=UNSET, alias="assessmentValue")
    """Numeric value of the record, corresponding to the toxval_type"""

    assessment_units: OptionalNullable[str] = Field(default=UNSET, alias="assessmentUnits")
    """Units of the numeric value"""

    study_type: OptionalNullable[str] = Field(default=UNSET, alias="studyType")
    """Study category based on exposure duration"""

    duration_value: OptionalNullable[float] = Field(default=UNSET, alias="durationValue")
    """Numeric length of exposure duration"""

    duration_units: OptionalNullable[str] = Field(default=UNSET, alias="durationUnits")
    """Units of the numeric exposure duration"""

    duration_days: OptionalNullable[float] = Field(default=UNSET, alias="durationDays")
    """Exposure duration expressed in days"""

    exposure_route: OptionalNullable[str] = Field(default=UNSET, alias="exposureRoute")
    """Exposure route to the test chemical"""

    media: OptionalNullable[str] = UNSET
    """Test chemical vehicle"""

    study_group: OptionalNullable[str] = Field(default=UNSET, alias="studyGroup")
    """A group of records within a source that are from the same study"""

    citation: OptionalNullable[str] = UNSET
    """Long form of the reference"""

    report_year: OptionalNullable[str] = Field(default=UNSET, alias="reportYear")
    """Report year"""

    tamdb_id: OptionalNullable[int] = Field(default=UNSET, alias="tamdbId")
    """Autoincremented database identifier for the cancer potency assessment record"""

    source_url: OptionalNullable[str] = Field(default=UNSET, alias="sourceUrl")
    """URL for the source"""

    subsource_url: OptionalNullable[str] = Field(default=UNSET, alias="subsourceUrl")
    """URL for the subsource"""

    stored_source_record: OptionalNullable[str] = Field(default=UNSET, alias="storedSourceRecord")
    """Clowder document link"""

    population: OptionalNullable[str] = UNSET
    """Population"""

    total_uncertainty_factor: OptionalNullable[str] = Field(default=UNSET, alias="totalUncertaintyFactor")
    """Total uncertainty factor"""

    tamdb_id_c: OptionalNullable[int] = Field(default=UNSET, alias="tamdbIdC")
    """Related tamdb_id from cancer assessment used to derive in vivo records"""

    in_vivo: OptionalNullable[list[AssessmentCancerPotencyInVivo]] = Field(default=UNSET, alias="inVivo")
    """Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is null)."""


class AssessmentCancerPotencyDict(TypedDict):
    id: int
    data_version: str
    cichem_id: str
    dtxsid: str
    source: NotRequired[str | None]
    sub_source: NotRequired[str | None]
    assessment_value_name_full: NotRequired[str | None]
    assessment_value_name_abbreviated: NotRequired[str | None]
    assessment_value_details: NotRequired[str | None]
    assessment_value_name_adjustment: NotRequired[str | None]
    assessment_value_name_category: NotRequired[str | None]
    assessment_value_type: NotRequired[str | None]
    assessment_value: NotRequired[float | None]
    assessment_units: NotRequired[str | None]
    study_type: NotRequired[str | None]
    duration_value: NotRequired[float | None]
    duration_units: NotRequired[str | None]
    duration_days: NotRequired[float | None]
    exposure_route: NotRequired[str | None]
    media: NotRequired[str | None]
    study_group: NotRequired[str | None]
    citation: NotRequired[str | None]
    report_year: NotRequired[str | None]
    tamdb_id: NotRequired[int | None]
    source_url: NotRequired[str | None]
    subsource_url: NotRequired[str | None]
    stored_source_record: NotRequired[str | None]
    population: NotRequired[str | None]
    total_uncertainty_factor: NotRequired[str | None]
    tamdb_id_c: NotRequired[int | None]
    in_vivo: NotRequired[list[AssessmentCancerPotencyInVivoDict] | None]
