from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Date, OptionalNullable, SdkBaseModel


class CollectionChemicalIntegrateResponse(SdkBaseModel):
    """Chemical summary row for integrating a collection's chemicals, drawn from the chemical details data"""

    chemical_id: OptionalNullable[int] = Field(default=UNSET, alias="chemicalId")
    """Database ID for chemical (internal)"""

    pubchem_cid: OptionalNullable[int] = Field(default=UNSET, alias="pubchemCid")
    """PubChem compound identifier (CID)"""

    cichem_id: str = Field(alias="cichemId")
    """Formatted checksum string ID for chemical"""

    dtxsid: str
    """DSSTox substance identifier (DTXSID)"""

    primary_name: OptionalNullable[str] = Field(default=UNSET, alias="primaryName")
    """Primary name of the chemical"""

    casrn: str
    """CAS Registry Number of the chemical"""

    systematic_name: OptionalNullable[str] = Field(default=UNSET, alias="systematicName")
    """Systematic name of the compound (nullable)"""

    inchikey: OptionalNullable[str] = UNSET
    """InChIKey of the compound (nullable)"""

    smiles: OptionalNullable[str] = UNSET
    """SMILES representation of the compound (nullable)"""

    qc_level_name: OptionalNullable[str] = Field(default=UNSET, alias="qcLevelName")
    """QC level name for the chemical"""

    qc_level_description: OptionalNullable[str] = Field(default=UNSET, alias="qcLevelDescription")
    """QC level description for the chemical"""

    export_date: Date = Field(alias="exportDate")
    """Date of export"""

    data_version: str = Field(alias="dataVersion")
    """Version of the data"""


class CollectionChemicalIntegrateResponseDict(TypedDict):
    chemical_id: NotRequired[int | None]
    pubchem_cid: NotRequired[int | None]
    cichem_id: str
    dtxsid: str
    primary_name: NotRequired[str | None]
    casrn: str
    systematic_name: NotRequired[str | None]
    inchikey: NotRequired[str | None]
    smiles: NotRequired[str | None]
    qc_level_name: NotRequired[str | None]
    qc_level_description: NotRequired[str | None]
    export_date: Date
    data_version: str
