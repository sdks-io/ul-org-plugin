from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class ChemicalDetailFullResponse(SdkBaseModel):
    """Core chemical and compound data from CIIW chemistry (dp.dp_chemical_details)"""

    id: int
    """Data Platform surrogate key"""

    chemical_id: OptionalNullable[int] = Field(default=UNSET, alias="chemicalId")
    """Database ID for chemical (internal)"""

    pubchem_cid: OptionalNullable[int] = Field(default=UNSET, alias="pubchemCid")
    """PubChem compound identifier (CID)"""

    cichem_id: str = Field(alias="cichemId")
    """Formatted checksum string ID for chemical"""

    cicomp_id: OptionalNullable[str] = Field(default=UNSET, alias="cicompId")
    """Formatted checksum string ID for compound (nullable)"""

    casrn: str
    """CAS Registry Number of the chemical"""

    dtxcid: OptionalNullable[str] = UNSET
    """DSSTox compound identifier (DTXCID)"""

    dtxsid: str
    """DSSTox substance identifier (DTXSID)"""

    chembl_id: OptionalNullable[str] = Field(default=UNSET, alias="chemblId")
    """ChEMBL identifier"""

    primary_name: OptionalNullable[str] = Field(default=UNSET, alias="primaryName")
    """Primary name of the chemical"""

    systematic_name: OptionalNullable[str] = Field(default=UNSET, alias="systematicName")
    """Systematic name of the compound (nullable)"""

    mol_formula: OptionalNullable[str] = Field(default=UNSET, alias="molFormula")
    """Molecular formula of the compound (nullable)"""

    monoisotopic_mass: OptionalNullable[float] = Field(default=UNSET, alias="monoisotopicMass")
    """Monoisotopic mass of the compound (nullable)"""

    average_mass: OptionalNullable[float] = Field(default=UNSET, alias="averageMass")
    """Average mass of the compound (nullable)"""

    smiles: OptionalNullable[str] = UNSET
    """SMILES representation of the compound (nullable)"""

    inchikey: OptionalNullable[str] = UNSET
    """InChIKey of the compound (nullable)"""

    inchi: OptionalNullable[str] = UNSET
    """InChI string of the compound (nullable)"""

    molfile: OptionalNullable[str] = UNSET
    """Molfile (V3000) of the compound (nullable)"""

    qc_level_name: OptionalNullable[str] = Field(default=UNSET, alias="qcLevelName")
    """QC level name for the chemical"""

    qc_level_description: OptionalNullable[str] = Field(default=UNSET, alias="qcLevelDescription")
    """QC level description for the chemical"""

    qc_level_weight: OptionalNullable[float] = Field(default=UNSET, alias="qcLevelWeight")
    """QC level weight for the chemical"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""


class ChemicalDetailFullResponseDict(TypedDict):
    id: int
    chemical_id: NotRequired[int | None]
    pubchem_cid: NotRequired[int | None]
    cichem_id: str
    cicomp_id: NotRequired[str | None]
    casrn: str
    dtxcid: NotRequired[str | None]
    dtxsid: str
    chembl_id: NotRequired[str | None]
    primary_name: NotRequired[str | None]
    systematic_name: NotRequired[str | None]
    mol_formula: NotRequired[str | None]
    monoisotopic_mass: NotRequired[float | None]
    average_mass: NotRequired[float | None]
    smiles: NotRequired[str | None]
    inchikey: NotRequired[str | None]
    inchi: NotRequired[str | None]
    molfile: NotRequired[str | None]
    qc_level_name: NotRequired[str | None]
    qc_level_description: NotRequired[str | None]
    qc_level_weight: NotRequired[float | None]
    export_date: Date
    data_version: str
