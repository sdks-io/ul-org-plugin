from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel


class TkExecSummaryResponse(SdkBaseModel):
    """TK data availability summary for a chemical across different tables"""

    table_name: Optional[str] = Field(default=UNSET, alias="tableName")
    """Name of the table being checked"""

    result: Optional[bool] = UNSET
    """Whether data exists in this table for the chemical"""


class TkExecSummaryResponseDict(TypedDict):
    table_name: NotRequired[str]
    result: NotRequired[bool]
