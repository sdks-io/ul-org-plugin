from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class CdrIndustrialDataResponse(SdkBaseModel):
    """EPA CDR Industrial use data"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    dtxsid: str
    """EPA DSSTox Substance Identifier"""

    reported_chemical_name: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalName")
    """Chemical name as reported in source"""

    reported_chemical_id: OptionalNullable[str] = Field(default=UNSET, alias="reportedChemicalId")
    """Chemical identifier as reported in source"""

    naics: OptionalNullable[str] = UNSET
    """NAICS code associated with chemical use in industrial processing, as reported in EPA CDR"""

    epa_facility_registry_id: OptionalNullable[str] = Field(default=UNSET, alias="epaFacilityRegistryId")
    """EPA Facility Registry Service Identifier"""

    site_address_line1: OptionalNullable[str] = Field(default=UNSET, alias="siteAddressLine1")
    """Facility address part 1"""

    site_address_line2: OptionalNullable[str] = Field(default=UNSET, alias="siteAddressLine2")
    """Facility address part 2"""

    site_city: OptionalNullable[str] = Field(default=UNSET, alias="siteCity")
    """Facility city"""

    site_county_parish: OptionalNullable[str] = Field(default=UNSET, alias="siteCountyParish")
    """Facility county or parish"""

    site_state: OptionalNullable[str] = Field(default=UNSET, alias="siteState")
    """Facility state"""

    site_postal_code: OptionalNullable[str] = Field(default=UNSET, alias="sitePostalCode")
    """Facility postal code"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""

    short_category: OptionalNullable[str] = Field(default=UNSET, alias="shortCategory")
    """Short category name"""


class CdrIndustrialDataResponseDict(TypedDict):
    id: int
    cichem_id: str
    dtxsid: str
    reported_chemical_name: NotRequired[str | None]
    reported_chemical_id: NotRequired[str | None]
    naics: NotRequired[str | None]
    epa_facility_registry_id: NotRequired[str | None]
    site_address_line1: NotRequired[str | None]
    site_address_line2: NotRequired[str | None]
    site_city: NotRequired[str | None]
    site_county_parish: NotRequired[str | None]
    site_state: NotRequired[str | None]
    site_postal_code: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
    short_category: NotRequired[str | None]
