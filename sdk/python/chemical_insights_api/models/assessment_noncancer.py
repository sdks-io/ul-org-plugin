from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel
from .assessment_noncancer_in_vivo import AssessmentNoncancerInVivo, AssessmentNoncancerInVivoDict


class AssessmentNoncancer(SdkBaseModel):
    """Noncancer assessment record with its derived in vivo summary records for the executive summary projection"""

    id: int
    """Autoincrement unique record identifier column"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date when data was exported from database version"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    dtxsid: str
    """DSSTox generic substance ID"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Unique Chemical ID"""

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

    doi: OptionalNullable[str] = UNSET
    """The reference Digital Object Identifier"""

    report_year: OptionalNullable[str] = Field(default=UNSET, alias="reportYear")
    """Report year"""

    source_hash: OptionalNullable[str] = Field(default=UNSET, alias="sourceHash")
    """Unique identifier for a record based on select record field values"""

    source_url: OptionalNullable[str] = Field(default=UNSET, alias="sourceUrl")
    """URL for the source"""

    subsource_url: OptionalNullable[str] = Field(default=UNSET, alias="subsourceUrl")
    """URL for the subsource"""

    stored_source_record: OptionalNullable[str] = Field(default=UNSET, alias="storedSourceRecord")
    """Clowder document link"""

    record_source_level: OptionalNullable[str] = Field(default=UNSET, alias="recordSourceLevel")
    """Tag for if the document is where the record was extracted (various) or an additional reference document
    (origin)"""

    study_year: OptionalNullable[str] = Field(default=UNSET, alias="studyYear")
    """The year in which the observation was made"""

    population: OptionalNullable[str] = UNSET
    """Population"""

    total_uncertainty_factor: OptionalNullable[str] = Field(default=UNSET, alias="totalUncertaintyFactor")
    """Total uncertainty factor"""

    pmid: OptionalNullable[str] = UNSET
    """PubMed identifier"""

    tamdb_id: OptionalNullable[int] = Field(default=UNSET, alias="tamdbId")
    """Autoincremented database identifier for the noncancer assessment record"""

    tamdb_id_nc: OptionalNullable[int] = Field(default=UNSET, alias="tamdbIdNc")
    """Related tamdb_id from noncancer assessment used to derive in vivo records"""

    in_vivo: OptionalNullable[list[AssessmentNoncancerInVivo]] = Field(default=UNSET, alias="inVivo")
    """Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_nc is null)."""


class AssessmentNoncancerDict(TypedDict):
    id: int
    export_date: RFC3339DateTime
    data_version: str
    dtxsid: str
    cichem_id: str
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
    duration_value: NotRequired[float | None]
    duration_units: NotRequired[str | None]
    duration_days: NotRequired[float | None]
    exposure_route: NotRequired[str | None]
    media: NotRequired[str | None]
    study_group: NotRequired[str | None]
    citation: NotRequired[str | None]
    doi: NotRequired[str | None]
    report_year: NotRequired[str | None]
    source_hash: NotRequired[str | None]
    source_url: NotRequired[str | None]
    subsource_url: NotRequired[str | None]
    stored_source_record: NotRequired[str | None]
    record_source_level: NotRequired[str | None]
    study_year: NotRequired[str | None]
    population: NotRequired[str | None]
    total_uncertainty_factor: NotRequired[str | None]
    pmid: NotRequired[str | None]
    tamdb_id: NotRequired[int | None]
    tamdb_id_nc: NotRequired[int | None]
    in_vivo: NotRequired[list[AssessmentNoncancerInVivoDict] | None]
