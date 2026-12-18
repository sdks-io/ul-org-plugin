from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class McAllDataResponse(SdkBaseModel):
    """Multi-concentration (mc) level-5 data joined to annotations, cytotox and AEDs; one row per mc5
    sample/endpoint."""

    id: int
    cichem_id: str = Field(alias="cichemId")
    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    aeid: OptionalNullable[int] = UNSET
    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    modl: OptionalNullable[str] = UNSET
    hitc: OptionalNullable[float] = UNSET
    actc: OptionalNullable[bool] = UNSET
    fitc: OptionalNullable[int] = UNSET
    fitc_ordr: OptionalNullable[int] = Field(default=UNSET, alias="fitcOrdr")
    coff: OptionalNullable[float] = UNSET
    actp: OptionalNullable[float] = UNSET
    model_type: OptionalNullable[int] = Field(default=UNSET, alias="modelType")
    bmad: OptionalNullable[float] = UNSET
    max_med: OptionalNullable[float] = Field(default=UNSET, alias="maxMed")
    scaled_top: OptionalNullable[float] = Field(default=UNSET, alias="scaledTop")
    high_conf_active: OptionalNullable[bool] = Field(default=UNSET, alias="highConfActive")
    a: OptionalNullable[float] = UNSET
    ac10: OptionalNullable[float] = UNSET
    ac1sd: OptionalNullable[float] = UNSET
    ac20: OptionalNullable[float] = UNSET
    ac5: OptionalNullable[float] = UNSET
    ac50: OptionalNullable[float] = UNSET
    ac50_loss: OptionalNullable[float] = Field(default=UNSET, alias="ac50Loss")
    acc: OptionalNullable[float] = UNSET
    b: OptionalNullable[float] = UNSET
    bmd: OptionalNullable[float] = UNSET
    bmdl: OptionalNullable[float] = UNSET
    bmdu: OptionalNullable[float] = UNSET
    bmr: OptionalNullable[float] = UNSET
    caikwt: OptionalNullable[float] = UNSET
    er: OptionalNullable[float] = UNSET
    ga: OptionalNullable[float] = UNSET
    hitcall: OptionalNullable[float] = UNSET
    la: OptionalNullable[float] = UNSET
    loec: OptionalNullable[float] = UNSET
    mll: OptionalNullable[float] = UNSET
    p: OptionalNullable[float] = UNSET
    q: OptionalNullable[float] = UNSET
    rmse: OptionalNullable[float] = UNSET
    top: OptionalNullable[float] = UNSET
    top_over_cutoff: OptionalNullable[float] = Field(default=UNSET, alias="topOverCutoff")
    tp: OptionalNullable[float] = UNSET
    flag: OptionalNullable[str] = UNSET
    nflg: OptionalNullable[int] = UNSET
    cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianUm")
    cytotox_lower_bound_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundUm")
    aed_ac50_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedAc50Sumcl50")
    aed_ac50_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedAc50Sumcl95")
    aed_acc_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedAccSumcl50")
    aed_acc_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedAccSumcl95")
    aed_bmd_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedBmdSumcl50")
    aed_bmd_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedBmdSumcl95")
    aed_val_unit: OptionalNullable[str] = Field(default=UNSET, alias="aedValUnit")
    httk_model: OptionalNullable[str] = Field(default=UNSET, alias="httkModel")
    invitrodb_version: OptionalNullable[str] = Field(default=UNSET, alias="invitrodbVersion")
    httk_version: OptionalNullable[str] = Field(default=UNSET, alias="httkVersion")
    cytotox_lower_css50: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerCss50")
    cytotox_median_css50: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianCss50")
    cytotox_lower_css95: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerCss95")
    cytotox_median_css95: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianCss95")
    cytotox_median_raw: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianRaw")
    cytotox_mad: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMad")
    global_mad: OptionalNullable[float] = Field(default=UNSET, alias="globalMad")
    cytotox_median_log: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianLog")
    cytotox_ntested: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxNtested")
    cytotox_nhit: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxNhit")
    cytotox_lower_bound_log: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundLog")
    chid: OptionalNullable[int] = UNSET
    spid: OptionalNullable[str] = UNSET
    m5id: OptionalNullable[int] = UNSET
    m4id: OptionalNullable[int] = UNSET
    export_date: RFC3339DateTime = Field(alias="exportDate")
    data_version: str = Field(alias="dataVersion")


class McAllDataResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    aeid: NotRequired[int | None]
    assay_component_endpoint_name: NotRequired[str | None]
    modl: NotRequired[str | None]
    hitc: NotRequired[float | None]
    actc: NotRequired[bool | None]
    fitc: NotRequired[int | None]
    fitc_ordr: NotRequired[int | None]
    coff: NotRequired[float | None]
    actp: NotRequired[float | None]
    model_type: NotRequired[int | None]
    bmad: NotRequired[float | None]
    max_med: NotRequired[float | None]
    scaled_top: NotRequired[float | None]
    high_conf_active: NotRequired[bool | None]
    a: NotRequired[float | None]
    ac10: NotRequired[float | None]
    ac1sd: NotRequired[float | None]
    ac20: NotRequired[float | None]
    ac5: NotRequired[float | None]
    ac50: NotRequired[float | None]
    ac50_loss: NotRequired[float | None]
    acc: NotRequired[float | None]
    b: NotRequired[float | None]
    bmd: NotRequired[float | None]
    bmdl: NotRequired[float | None]
    bmdu: NotRequired[float | None]
    bmr: NotRequired[float | None]
    caikwt: NotRequired[float | None]
    er: NotRequired[float | None]
    ga: NotRequired[float | None]
    hitcall: NotRequired[float | None]
    la: NotRequired[float | None]
    loec: NotRequired[float | None]
    mll: NotRequired[float | None]
    p: NotRequired[float | None]
    q: NotRequired[float | None]
    rmse: NotRequired[float | None]
    top: NotRequired[float | None]
    top_over_cutoff: NotRequired[float | None]
    tp: NotRequired[float | None]
    flag: NotRequired[str | None]
    nflg: NotRequired[int | None]
    cytotox_median_um: NotRequired[float | None]
    cytotox_lower_bound_um: NotRequired[float | None]
    aed_ac50_sumcl50: NotRequired[float | None]
    aed_ac50_sumcl95: NotRequired[float | None]
    aed_acc_sumcl50: NotRequired[float | None]
    aed_acc_sumcl95: NotRequired[float | None]
    aed_bmd_sumcl50: NotRequired[float | None]
    aed_bmd_sumcl95: NotRequired[float | None]
    aed_val_unit: NotRequired[str | None]
    httk_model: NotRequired[str | None]
    invitrodb_version: NotRequired[str | None]
    httk_version: NotRequired[str | None]
    cytotox_lower_css50: NotRequired[float | None]
    cytotox_median_css50: NotRequired[float | None]
    cytotox_lower_css95: NotRequired[float | None]
    cytotox_median_css95: NotRequired[float | None]
    cytotox_median_raw: NotRequired[float | None]
    cytotox_mad: NotRequired[float | None]
    global_mad: NotRequired[float | None]
    cytotox_median_log: NotRequired[float | None]
    cytotox_ntested: NotRequired[float | None]
    cytotox_nhit: NotRequired[float | None]
    cytotox_lower_bound_log: NotRequired[float | None]
    chid: NotRequired[int | None]
    spid: NotRequired[str | None]
    m5id: NotRequired[int | None]
    m4id: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
