from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class IntakePathwayFullResponse(SdkBaseModel):
    """Predicted exposure pathway probabilities from the SEEM framework for chemicals"""

    id: int
    """Table primary key"""

    dtxsid: str
    """EPA DSSTox Substance Identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Chemical Identifier"""

    probability_dietary: OptionalNullable[str] = Field(default=UNSET, alias="probabilityDietary")
    """Probability of dietary pathway from SEEM framework"""

    probability_residential: OptionalNullable[str] = Field(default=UNSET, alias="probabilityResidential")
    """Probability of residential/consumer pathway from SEEM framework"""

    probability_ffpesticide: OptionalNullable[str] = Field(default=UNSET, alias="probabilityFfpesticide")
    """Probability of far field pesticide pathway from SEEM framework"""

    probability_industrial: OptionalNullable[str] = Field(default=UNSET, alias="probabilityIndustrial")
    """Probability of industrial pathway from SEEM framework"""

    reference: OptionalNullable[str] = UNSET
    """Publication associated with prediction"""

    doi: OptionalNullable[str] = UNSET
    """DOI of publication"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class IntakePathwayFullResponseDict(TypedDict):
    id: int
    dtxsid: str
    cichem_id: str
    probability_dietary: NotRequired[str | None]
    probability_residential: NotRequired[str | None]
    probability_ffpesticide: NotRequired[str | None]
    probability_industrial: NotRequired[str | None]
    reference: NotRequired[str | None]
    doi: NotRequired[str | None]
    export_date: RFC3339DateTime
    data_version: str
