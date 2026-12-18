from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class HttkMetricsResponse(SdkBaseModel):
    """HTTK and IVIVE metrics including chemical counts, in-vivo data, and HTTK measurements"""

    metric_group: Optional[str] = Field(default=UNSET, alias="metricGroup")
    """Metric group category"""

    metric_name: Optional[str] = Field(default=UNSET, alias="metricName")
    """Metric name within the group"""

    result_count: Optional[int] = Field(default=UNSET, alias="resultCount")
    """Count of records for this metric"""


class HttkMetricsResponseDict(TypedDict):
    metric_group: NotRequired[str]
    metric_name: NotRequired[str]
    result_count: NotRequired[int]
