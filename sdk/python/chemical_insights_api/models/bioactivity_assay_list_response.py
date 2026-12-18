from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class BioactivityAssayListResponse(SdkBaseModel):
    """mv_bioactivity exploded by assay-list membership (one row per endpoint x list)."""

    id: int
    """Surrogate bigint row key for this materialized view (ROW_NUMBER)"""

    cichem_id: str = Field(alias="cichemId")
    """CIChem checksum chemical identifier used to join to CIRI chemical records"""

    dsstox_substance_id: OptionalNullable[str] = Field(default=UNSET, alias="dsstoxSubstanceId")
    """DSSTox substance identifier (DTXSID) for the tested chemical"""

    aeid: OptionalNullable[int] = UNSET
    """invitrodb assay endpoint id (aeid)"""

    assay_component_endpoint_name: OptionalNullable[str] = Field(default=UNSET, alias="assayComponentEndpointName")
    """Name of the assay component endpoint (aeid)"""

    modl: OptionalNullable[str] = UNSET
    """Winning tcplfit2 curve-fit model name (e.g. hill, gnls, cnst)"""

    fitc: OptionalNullable[int] = UNSET
    """tcpl fit category code describing the curve-fit outcome and shape"""

    fitc_ordr: OptionalNullable[int] = Field(default=UNSET, alias="fitcOrdr")
    """Derived fit-category rank (0/1/2) from fitc codes, used to order curve quality"""

    actp: OptionalNullable[float] = UNSET
    """Activity probability from the mc5 hitcall model (mc5 actp)"""

    model_type: OptionalNullable[int] = Field(default=UNSET, alias="modelType")
    """tcplfit2 winning-model type/directionality indicator (mc5 model_type)"""

    coff: OptionalNullable[float] = UNSET
    """Efficacy cutoff in response units used to call activity (mc)"""

    hitc: OptionalNullable[float] = UNSET
    """Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5"""

    actc: OptionalNullable[bool] = UNSET
    """Active call flag: true when continuous hitcall hitc >= 0.9"""

    bmad: OptionalNullable[float] = UNSET
    """Baseline median absolute deviation, the noise estimate for the endpoint (mc)"""

    max_med: OptionalNullable[float] = Field(default=UNSET, alias="maxMed")
    """Maximum median response observed across tested concentrations (mc)"""

    coff_sc: OptionalNullable[float] = Field(default=UNSET, alias="coffSc")
    """Single-conc efficacy cutoff in response units"""

    hitc_sc: OptionalNullable[float] = Field(default=UNSET, alias="hitcSc")
    """Single-conc hitcall (active/inactive) for the sc representative point"""

    bmad_sc: OptionalNullable[float] = Field(default=UNSET, alias="bmadSc")
    """Baseline median absolute deviation for the single-conc data"""

    max_med_sc: OptionalNullable[float] = Field(default=UNSET, alias="maxMedSc")
    """Maximum median response in the single-conc data"""

    conc_sc: OptionalNullable[float] = Field(default=UNSET, alias="concSc")
    """Single-conc test concentration for the sc representative point (uM)"""

    a: OptionalNullable[float] = UNSET
    """tcplfit2 scale parameter a; response-scale term whose meaning depends on the winning model"""

    ac10: OptionalNullable[float] = UNSET
    """Concentration at 10 percent of maximal response (uM)"""

    ac1sd: OptionalNullable[float] = UNSET
    """Concentration at 1 baseline SD (bmad) above baseline (uM)"""

    ac20: OptionalNullable[float] = UNSET
    """Concentration at 20 percent of maximal response (uM)"""

    ac5: OptionalNullable[float] = UNSET
    """Concentration at 5 percent of maximal response (uM)"""

    ac50: OptionalNullable[float] = UNSET
    """Half-maximal activity concentration, AC50 (uM)"""

    ac50_loss: OptionalNullable[float] = Field(default=UNSET, alias="ac50Loss")
    """Loss-side half-maximal concentration for the gain-loss model (uM)"""

    acc: OptionalNullable[float] = UNSET
    """Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)"""

    b: OptionalNullable[float] = UNSET
    """tcplfit2 concentration-scale parameter b; meaning depends on the winning model"""

    bmd: OptionalNullable[float] = UNSET
    """Benchmark dose concentration producing the benchmark response BMR (uM)"""

    bmdl: OptionalNullable[float] = UNSET
    """Lower confidence bound on the benchmark dose (uM)"""

    bmdu: OptionalNullable[float] = UNSET
    """Upper confidence bound on the benchmark dose (uM)"""

    bmr: OptionalNullable[float] = UNSET
    """Benchmark response level used to derive the BMD (response units)"""

    caikwt: OptionalNullable[float] = UNSET
    """Akaike weight of the constant model vs winning model (continuous hitcall component)"""

    er: OptionalNullable[float] = UNSET
    """Fitted error term: scale of the Student-t error distribution (log scale)"""

    ga: OptionalNullable[float] = UNSET
    """Gain AC50 parameter: concentration at half-maximal gain response (uM)"""

    hitcall: OptionalNullable[float] = UNSET
    """Continuous hitcall (0-1 active probability) from mc5_param; >=0.9 treated as active"""

    la: OptionalNullable[float] = UNSET
    """Loss AC50 parameter for the gain-loss (gnls) model (concentration, uM)"""

    loec: OptionalNullable[float] = UNSET
    """Lowest observed effect concentration (uM)"""

    mll: OptionalNullable[float] = UNSET
    """Maximum log-likelihood of the winning model fit"""

    p: OptionalNullable[float] = UNSET
    """Gain power / slope (Hill coefficient) parameter of the winning model"""

    q: OptionalNullable[float] = UNSET
    """Loss power / slope parameter for the gain-loss (gnls) model"""

    rmse: OptionalNullable[float] = UNSET
    """Root mean square error of the winning model fit"""

    top: OptionalNullable[float] = UNSET
    """Modeled top: maximal response of the winning curve in response units"""

    top_over_cutoff: OptionalNullable[float] = Field(default=UNSET, alias="topOverCutoff")
    """Ratio of modeled top to the efficacy cutoff (dimensionless efficacy)"""

    tp: OptionalNullable[float] = UNSET
    """Top parameter (tp): theoretical maximal modeled response of the winning curve"""

    scaled_top: OptionalNullable[float] = Field(default=UNSET, alias="scaledTop")
    """Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)"""

    flag: OptionalNullable[str] = UNSET
    """invitrodb mc6 flag method ids raised on the fit (comma-separated list)"""

    nflg: OptionalNullable[int] = UNSET
    """Count of mc6 fit flags raised for the mc series"""

    high_conf_active: OptionalNullable[bool] = Field(default=UNSET, alias="highConfActive")
    """High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36"""

    representative_sample: OptionalNullable[bool] = Field(default=UNSET, alias="representativeSample")
    """True when this row is the representative mc sample for the aeid/substance"""

    cytotox_median_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianUm")
    """Cytotoxicity burst median concentration (uM)"""

    cytotox_lower_bound_um: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundUm")
    """Lower bound of the cytotoxicity burst concentration (uM)"""

    aed_ac50_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedAc50Sumcl50")
    """AED from AC50 via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)"""

    aed_ac50_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedAc50Sumcl95")
    """AED from AC50 via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)"""

    aed_acc_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedAccSumcl50")
    """AED from ACC via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)"""

    aed_acc_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedAccSumcl95")
    """AED from ACC via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)"""

    aed_bmd_sumcl50: OptionalNullable[float] = Field(default=UNSET, alias="aedBmdSumcl50")
    """AED from BMD via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)"""

    aed_bmd_sumcl95: OptionalNullable[float] = Field(default=UNSET, alias="aedBmdSumcl95")
    """AED from BMD via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)"""

    aed_val_unit: OptionalNullable[str] = Field(default=UNSET, alias="aedValUnit")
    """Units of the AED values (mg/kg/day)"""

    httk_model: OptionalNullable[str] = Field(default=UNSET, alias="httkModel")
    """HTTK toxicokinetic model used to derive Css and AEDs"""

    invitrodb_version: OptionalNullable[str] = Field(default=UNSET, alias="invitrodbVersion")
    """invitrodb release version of the source bioactivity data (e.g. 4.3)"""

    httk_version: OptionalNullable[str] = Field(default=UNSET, alias="httkVersion")
    """R httk package version used for the AED calculations"""

    cytotox_lower_css50: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerCss50")
    """AED of the cytotox lower-bound burst using 50th-percentile Css (mg/kg/day)"""

    cytotox_median_css50: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianCss50")
    """AED of the cytotox median burst using 50th-percentile Css (mg/kg/day)"""

    cytotox_lower_css95: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerCss95")
    """AED of the cytotox lower-bound burst using 95th-percentile Css (mg/kg/day)"""

    cytotox_median_css95: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianCss95")
    """AED of the cytotox median burst using 95th-percentile Css (mg/kg/day)"""

    assay_name: OptionalNullable[str] = Field(default=UNSET, alias="assayName")
    """Human-readable assay name"""

    assay_desc: OptionalNullable[str] = Field(default=UNSET, alias="assayDesc")
    """Assay description text"""

    timepoint_hr: OptionalNullable[float] = Field(default=UNSET, alias="timepointHr")
    """Assay readout timepoint in hours"""

    organism: OptionalNullable[str] = UNSET
    """Source organism of the assay biological system"""

    tissue: OptionalNullable[str] = UNSET
    """Tissue of origin for the assay system"""

    cell_format: OptionalNullable[str] = Field(default=UNSET, alias="cellFormat")
    """Cell format of the assay (e.g. cell line, primary cells, cell-free)"""

    cell_short_name: OptionalNullable[str] = Field(default=UNSET, alias="cellShortName")
    """Short name of the cell line or cell type used"""

    assay_source_name: OptionalNullable[str] = Field(default=UNSET, alias="assaySourceName")
    """Assay source or vendor name (e.g. ATG, NVS, BSK)"""

    intended_target_family: OptionalNullable[str] = Field(default=UNSET, alias="intendedTargetFamily")
    """Intended target family of the assay (e.g. nuclear receptor)"""

    assay_list_names: OptionalNullable[str] = Field(default=UNSET, alias="assayListNames")
    """Assay collections (lists) containing this endpoint (semicolon list)"""

    official_symbol_collapsed: OptionalNullable[str] = Field(default=UNSET, alias="officialSymbolCollapsed")
    """Official gene symbols for the assay targets (semicolon list)"""

    cytotox_median_raw: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianRaw")
    """Raw median cytotoxicity concentration before global-MAD adjustment (uM)"""

    cytotox_mad: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMad")
    """Median absolute deviation of the cytotoxicity concentrations (log10 scale)"""

    global_mad: OptionalNullable[float] = Field(default=UNSET, alias="globalMad")
    """Global median absolute deviation floor applied to the cytotox estimate"""

    cytotox_median_log: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxMedianLog")
    """Log10 of the median cytotoxicity burst concentration"""

    cytotox_ntested: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxNtested")
    """Number of cytotoxicity/burst assays tested for the chemical"""

    cytotox_nhit: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxNhit")
    """Number of cytotoxicity/burst assays called active for the chemical"""

    cytotox_lower_bound_log: OptionalNullable[float] = Field(default=UNSET, alias="cytotoxLowerBoundLog")
    """Log10 of the lower-bound cytotoxicity burst concentration"""

    chid: OptionalNullable[int] = UNSET
    """invitrodb internal chemical id (chid)"""

    spid: OptionalNullable[str] = UNSET
    """invitrodb sample id (spid) for the tested chemical sample"""

    m5id: OptionalNullable[int] = UNSET
    """invitrodb level-5 series id (m5id) for the multi-conc hitcall record"""

    m4id: OptionalNullable[int] = UNSET
    """invitrodb level-4 series id (m4id) for the multi-conc concentration-response series"""

    s2id: OptionalNullable[int] = UNSET
    """invitrodb single-conc level-2 (hitcall) series id (s2id)"""

    s1id: OptionalNullable[int] = UNSET
    """invitrodb single-conc level-1 (normalized) series id (s1id)"""

    assay_list_id: OptionalNullable[int] = Field(default=UNSET, alias="assayListId")
    """invitrodb assay list (collection) id"""

    assay_list_name: OptionalNullable[str] = Field(default=UNSET, alias="assayListName")
    """Assay collection (list) name"""

    n_assay_endpoints_in_list: OptionalNullable[int] = Field(default=UNSET, alias="nAssayEndpointsInList")
    """Number of assay endpoints defined in the collection"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Date the source data were exported from invitrodb/HTTK"""

    data_version: str = Field(alias="dataVersion")
    """Version tag of the served data snapshot"""


class BioactivityAssayListResponseDict(TypedDict):
    id: int
    cichem_id: str
    dsstox_substance_id: NotRequired[str | None]
    aeid: NotRequired[int | None]
    assay_component_endpoint_name: NotRequired[str | None]
    modl: NotRequired[str | None]
    fitc: NotRequired[int | None]
    fitc_ordr: NotRequired[int | None]
    actp: NotRequired[float | None]
    model_type: NotRequired[int | None]
    coff: NotRequired[float | None]
    hitc: NotRequired[float | None]
    actc: NotRequired[bool | None]
    bmad: NotRequired[float | None]
    max_med: NotRequired[float | None]
    coff_sc: NotRequired[float | None]
    hitc_sc: NotRequired[float | None]
    bmad_sc: NotRequired[float | None]
    max_med_sc: NotRequired[float | None]
    conc_sc: NotRequired[float | None]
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
    scaled_top: NotRequired[float | None]
    flag: NotRequired[str | None]
    nflg: NotRequired[int | None]
    high_conf_active: NotRequired[bool | None]
    representative_sample: NotRequired[bool | None]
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
    assay_name: NotRequired[str | None]
    assay_desc: NotRequired[str | None]
    timepoint_hr: NotRequired[float | None]
    organism: NotRequired[str | None]
    tissue: NotRequired[str | None]
    cell_format: NotRequired[str | None]
    cell_short_name: NotRequired[str | None]
    assay_source_name: NotRequired[str | None]
    intended_target_family: NotRequired[str | None]
    assay_list_names: NotRequired[str | None]
    official_symbol_collapsed: NotRequired[str | None]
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
    s2id: NotRequired[int | None]
    s1id: NotRequired[int | None]
    assay_list_id: NotRequired[int | None]
    assay_list_name: NotRequired[str | None]
    n_assay_endpoints_in_list: NotRequired[int | None]
    export_date: RFC3339DateTime
    data_version: str
