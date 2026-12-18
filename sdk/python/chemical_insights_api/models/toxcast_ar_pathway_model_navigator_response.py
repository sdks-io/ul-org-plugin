from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class ToxcastArPathwayModelNavigatorResponse(SdkBaseModel):
    """Cipher projection of ToxCast AR pathway model, combining agonist and antagonist rows (via UNION) into a unified
    mode/auc shape for UI presentation"""

    model_type: OptionalNullable[str] = Field(default=UNSET, alias="modelType")
    """Type of model used"""

    model: OptionalNullable[str] = UNSET
    """Model name or identifier"""

    endpoint: OptionalNullable[str] = UNSET
    """Biological endpoint measured"""

    mode: OptionalNullable[str] = UNSET
    """Mode of activity: agonist_mode or antagonist_mode depending on the source row"""

    auc: OptionalNullable[float] = UNSET
    """Area under the curve for the given mode (agonist or antagonist)"""

    auc_min95ci: OptionalNullable[float] = Field(default=UNSET, alias="aucMin95ci")
    """Minimum bound of the 95% confidence interval for AUC"""

    auc_max95ci: OptionalNullable[float] = Field(default=UNSET, alias="aucMax95ci")
    """Maximum bound of the 95% confidence interval for AUC"""

    ant_confirmation_data_flag: OptionalNullable[str] = Field(default=UNSET, alias="antConfirmationDataFlag")
    """Antagonist confirmation data flag"""

    conf_score: OptionalNullable[int] = Field(default=UNSET, alias="confScore")
    """Confidence score"""

    doi: OptionalNullable[str] = UNSET
    """Digital Object Identifier for reference"""

    pmid: OptionalNullable[int] = UNSET
    """PubMed ID for reference"""

    ref_name: OptionalNullable[str] = Field(default=UNSET, alias="refName")
    """Reference name or citation"""

    avg_zcore: OptionalNullable[float] = Field(default=UNSET, alias="avgZcore")
    """Average Z-score"""

    cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianUm")
    """Median cytotoxicity in micromolar"""

    cytotox_lower_bound_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundUm")
    """Lower bound cytotoxicity in micromolar"""

    cytotox_assays_hit: OptionalNullable[int] = Field(default=UNSET, alias="cytotoxAssaysHit")
    """Number of cytotoxicity assays hit"""

    pseudo_ac50_median: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAc50Median")
    """Median pseudo AC50 value"""

    pseudo_ac50_min: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAc50Min")
    """Minimum pseudo AC50 value"""

    pseudo_ac10_median: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAc10Median")
    """Median pseudo AC10 value"""

    pseudo_ac10_min: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAc10Min")
    """Minimum pseudo AC10 value"""

    pseudo_acc_median: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAccMedian")
    """Median pseudo ACC value"""

    pseudo_acc_min: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAccMin")
    """Minimum pseudo ACC value"""

    pseudo_acb_median: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAcbMedian")
    """Median pseudo ACB value"""

    pseudo_acb_min: OptionalNullable[float] = Field(default=UNSET, alias="pseudoAcbMin")
    """Minimum pseudo ACB value"""

    maximum_receptor: OptionalNullable[str] = Field(default=UNSET, alias="maximumReceptor")
    """Maximum receptor type"""

    n_assays_tested: OptionalNullable[int] = Field(default=UNSET, alias="nAssaysTested")
    """Number of assays tested"""

    n_assays_hit: OptionalNullable[int] = Field(default=UNSET, alias="nAssaysHit")
    """Number of assays hit"""

    n_assays_hit_hi_z: OptionalNullable[int] = Field(default=UNSET, alias="nAssaysHitHiZ")
    """Number of assays hit with high Z-score"""

    n_assays_hit_lo_z: OptionalNullable[int] = Field(default=UNSET, alias="nAssaysHitLoZ")
    """Number of assays hit with low Z-score"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date when data was exported"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""

    projection: Literal["cipher-toxcast-ar"] = "cipher-toxcast-ar"


class ToxcastArPathwayModelNavigatorResponseDict(TypedDict):
    model_type: NotRequired[str | None]
    model: NotRequired[str | None]
    endpoint: NotRequired[str | None]
    mode: NotRequired[str | None]
    auc: NotRequired[float | None]
    auc_min95ci: NotRequired[float | None]
    auc_max95ci: NotRequired[float | None]
    ant_confirmation_data_flag: NotRequired[str | None]
    conf_score: NotRequired[int | None]
    doi: NotRequired[str | None]
    pmid: NotRequired[int | None]
    ref_name: NotRequired[str | None]
    avg_zcore: NotRequired[float | None]
    cytotox_median_um: NotRequired[float | None]
    cytotox_lower_bound_um: NotRequired[float | None]
    cytotox_assays_hit: NotRequired[int | None]
    pseudo_ac50_median: NotRequired[float | None]
    pseudo_ac50_min: NotRequired[float | None]
    pseudo_ac10_median: NotRequired[float | None]
    pseudo_ac10_min: NotRequired[float | None]
    pseudo_acc_median: NotRequired[float | None]
    pseudo_acc_min: NotRequired[float | None]
    pseudo_acb_median: NotRequired[float | None]
    pseudo_acb_min: NotRequired[float | None]
    maximum_receptor: NotRequired[str | None]
    n_assays_tested: NotRequired[int | None]
    n_assays_hit: NotRequired[int | None]
    n_assays_hit_hi_z: NotRequired[int | None]
    n_assays_hit_lo_z: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["cipher-toxcast-ar"]
