from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class PredictedFunctionalUseResponse(SdkBaseModel):
    """Predicted functional use for chemicals in CiExpo-Use based on Quantitative Structure Use Relationship models of
    Phillips et al., doi: 10.1039/C6GC02744J"""

    id: int
    """Table primary key"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical Insights Registry of Chemicals Identifier"""

    harmonized_functional_use: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedFunctionalUse")
    """Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J"""

    probability: OptionalNullable[float] = UNSET
    """Probability of the chemical having the harmonized functional use, as predicted by the QSUR model in Phillips et
    al., doi: 10.1039/C6GC02744J"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date exported from database"""

    data_version: str = Field(alias="dataVersion")
    """Database version"""


class PredictedFunctionalUseResponseDict(TypedDict):
    id: int
    cichem_id: str
    harmonized_functional_use: NotRequired[str | None]
    probability: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
