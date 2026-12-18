from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class MinimumBioactivityResponse(SdkBaseModel):
    """Minimum bioactive concentrations (MBC) and MBC-derived AEDs per substance."""

    id: int
    """Surrogate bigint row key for this materialized view (ROW_NUMBER)"""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    mbc_targeted_battery: OptionalNullable[float] = Field(default=UNSET, alias="mbcTargetedBattery")
    """Minimum bioactive concentration across the targeted assay battery (uM)"""

    mbc_acc_p05: OptionalNullable[float] = Field(default=UNSET, alias="mbcAccP05")
    """5th-percentile ACC minimum bioactive concentration (uM)"""

    mbc_ac50_p05: OptionalNullable[float] = Field(default=UNSET, alias="mbcAc50P05")
    """5th-percentile AC50 minimum bioactive concentration (uM)"""

    mbc_targeted_battery_aed_sumcl50: OptionalNullable[float] = Field(
        default=UNSET, alias="mbcTargetedBatteryAedSumcl50"
    )
    """AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day)"""

    mbc_acc_p05_aed_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="mbcAccP05AedSumcl50")
    """AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day)"""

    mbc_ac50_p05_aed_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="mbcAc50P05AedSumcl50")
    """AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day)"""

    mbc_targeted_battery_aed_sumcl95: OptionalNullable[float] = Field(
        default=UNSET, alias="mbcTargetedBatteryAedSumcl95"
    )
    """AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day)"""

    mbc_acc_p05_aed_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="mbcAccP05AedSumcl95")
    """AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day)"""

    mbc_ac50_p05_aed_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="mbcAc50P05AedSumcl95")
    """AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day)"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date the source data were exported from invitrodb/HTTK"""

    data_version: str = Field(alias="dataVersion")
    """Version tag of the served data snapshot"""


class MinimumBioactivityResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    mbc_targeted_battery: NotRequired[float | None]
    mbc_acc_p05: NotRequired[float | None]
    mbc_ac50_p05: NotRequired[float | None]
    mbc_targeted_battery_aed_sumcl50: NotRequired[float | None]
    mbc_acc_p05_aed_sumcl50: NotRequired[float | None]
    mbc_ac50_p05_aed_sumcl50: NotRequired[float | None]
    mbc_targeted_battery_aed_sumcl95: NotRequired[float | None]
    mbc_acc_p05_aed_sumcl95: NotRequired[float | None]
    mbc_ac50_p05_aed_sumcl95: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
