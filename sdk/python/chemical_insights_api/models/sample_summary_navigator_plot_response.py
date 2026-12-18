from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, SdkBaseModel


class SampleSummaryNavigatorPlotResponse(SdkBaseModel):
    """Sample summary aggregated data for Navigator plot visualization"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier"""

    short_source_name: OptionalNullable[str] = Field(default=UNSET, alias="shortSourceName")
    """Short source name for grouping"""

    harmonized_medium: OptionalNullable[str] = Field(default=UNSET, alias="harmonizedMedium")
    """Harmonized medium classification"""

    count_type: OptionalNullable[str] = Field(default=UNSET, alias="countType")
    """Type of count: n_samples or n_detections"""

    count_type_label: OptionalNullable[str] = Field(default=UNSET, alias="countTypeLabel")
    """Human-readable count type label: Samples or Detections"""

    count_plot: OptionalNullable[float] = Field(default=UNSET, alias="countPlot")
    """Count value for plotting (minimum 0.0001 for log scale)"""

    projection: Literal["cipher-smpl-smry-plot"] = "cipher-smpl-smry-plot"


class SampleSummaryNavigatorPlotResponseDict(TypedDict):
    cichem_id: str
    short_source_name: NotRequired[str | None]
    harmonized_medium: NotRequired[str | None]
    count_type: NotRequired[str | None]
    count_type_label: NotRequired[str | None]
    count_plot: NotRequired[float | None]
    projection: Literal["cipher-smpl-smry-plot"]
