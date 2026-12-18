from __future__ import annotations

from typing import Literal

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, OptionalNullable, RFC3339DateTime, SdkBaseModel


class OperaCerappComparaEndpointDetailResponse(SdkBaseModel):
    """Detail projection of OPERA CERAPP/CoMPARA endpoint predictions (all fields including arrays)"""

    id: int
    """Internal record identifier"""

    cichem_id: str = Field(alias="cichemId")
    """Chemical identifier (cichem_id)"""

    model_type: OptionalNullable[str] = Field(default=UNSET, alias="modelType")
    """Model type"""

    model: OptionalNullable[str] = UNSET
    """Model name"""

    endpoint: OptionalNullable[str] = UNSET
    """Endpoint name"""

    mode: OptionalNullable[str] = UNSET
    """Mode"""

    prediction: OptionalNullable[int] = UNSET
    """Prediction value"""

    prediction_type: OptionalNullable[str] = Field(default=UNSET, alias="predictionType")
    """Prediction type"""

    ad_reliability: OptionalNullable[str] = Field(default=UNSET, alias="adReliability")
    """Applicability domain reliability"""

    ad_flag: OptionalNullable[bool] = Field(default=UNSET, alias="adFlag")
    """Applicability domain flag"""

    ad_index: OptionalNullable[float] = Field(default=UNSET, alias="adIndex")
    """Applicability domain index"""

    conf_index: OptionalNullable[float] = Field(default=UNSET, alias="confIndex")
    """Confidence index"""

    opera_version: OptionalNullable[str] = Field(default=UNSET, alias="operaVersion")
    """OPERA version"""

    cas_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="casNeighbors")
    """Array of CAS neighbor identifiers"""

    inchi_key_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="inchiKeyNeighbors")
    """Array of InChI key neighbor identifiers"""

    dtxsid_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="dtxsidNeighbors")
    """Array of DTXSID neighbor identifiers"""

    exp_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="expNeighbors")
    """Array of experimental neighbor values"""

    pred_neighbors: OptionalNullable[list[str]] = Field(default=UNSET, alias="predNeighbors")
    """Array of prediction neighbor values"""

    molecule_id: OptionalNullable[int] = Field(default=UNSET, alias="moleculeId")
    """Molecule identifier"""

    inchikey: OptionalNullable[str] = UNSET
    """InChI key"""

    original_smiles: OptionalNullable[str] = Field(default=UNSET, alias="originalSmiles")
    """Original SMILES string"""

    num_connected_components: OptionalNullable[int] = Field(default=UNSET, alias="numConnectedComponents")
    """Number of connected components"""

    canonical_qsarr: OptionalNullable[str] = Field(default=UNSET, alias="canonicalQsarr")
    """Canonical QSAR-ready structure"""

    inchi_code_qsarr: OptionalNullable[str] = Field(default=UNSET, alias="inchiCodeQsarr")
    """InChI code QSAR-ready"""

    inchi_key_qsarr: OptionalNullable[str] = Field(default=UNSET, alias="inchiKeyQsarr")
    """InChI key QSAR-ready"""

    salt_solvent: OptionalNullable[str] = Field(default=UNSET, alias="saltSolvent")
    """Salt or solvent information"""

    salt_solvent_id: OptionalNullable[int] = Field(default=UNSET, alias="saltSolventId")
    """Salt or solvent identifier"""

    is_qsar_ready: OptionalNullable[bool] = Field(default=UNSET, alias="isQsarReady")
    """QSAR-ready flag"""

    discard_error: OptionalNullable[str] = Field(default=UNSET, alias="discardError")
    """Discard error message"""

    monoisotopic_mass: OptionalNullable[float] = Field(default=UNSET, alias="monoisotopicMass")
    """Monoisotopic mass"""

    average_mass: OptionalNullable[float] = Field(default=UNSET, alias="averageMass")
    """Average mass"""

    export_date: RFC3339DateTime = Field(alias="exportDate")
    """Data export date (ISO-8601 timestamp)"""

    data_version: str = Field(alias="dataVersion")
    """Data version"""

    projection: Literal["detail"] = "detail"


class OperaCerappComparaEndpointDetailResponseDict(TypedDict):
    id: int
    cichem_id: str
    model_type: NotRequired[str | None]
    model: NotRequired[str | None]
    endpoint: NotRequired[str | None]
    mode: NotRequired[str | None]
    prediction: NotRequired[int | None]
    prediction_type: NotRequired[str | None]
    ad_reliability: NotRequired[str | None]
    ad_flag: NotRequired[bool | None]
    ad_index: NotRequired[float | None]
    conf_index: NotRequired[float | None]
    opera_version: NotRequired[str | None]
    cas_neighbors: NotRequired[list[str] | None]
    inchi_key_neighbors: NotRequired[list[str] | None]
    dtxsid_neighbors: NotRequired[list[str] | None]
    exp_neighbors: NotRequired[list[str] | None]
    pred_neighbors: NotRequired[list[str] | None]
    molecule_id: NotRequired[int | None]
    inchikey: NotRequired[str | None]
    original_smiles: NotRequired[str | None]
    num_connected_components: NotRequired[int | None]
    canonical_qsarr: NotRequired[str | None]
    inchi_code_qsarr: NotRequired[str | None]
    inchi_key_qsarr: NotRequired[str | None]
    salt_solvent: NotRequired[str | None]
    salt_solvent_id: NotRequired[int | None]
    is_qsar_ready: NotRequired[bool | None]
    discard_error: NotRequired[str | None]
    monoisotopic_mass: NotRequired[float | None]
    average_mass: NotRequired[float | None]
    export_date: RFC3339DateTime
    data_version: str
    projection: Literal["detail"]
