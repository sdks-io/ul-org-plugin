from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..chemical_collection_catalog_full_response import (
    ChemicalCollectionCatalogFullResponse,
    ChemicalCollectionCatalogFullResponseDict,
)
from ..chemical_collection_catalog_standard_response import (
    ChemicalCollectionCatalogStandardResponse,
    ChemicalCollectionCatalogStandardResponseDict,
)
from ..chemical_collection_navigator_chm_cols_histo_response import (
    ChemicalCollectionNavigatorChmColsHistoResponse,
    ChemicalCollectionNavigatorChmColsHistoResponseDict,
)
from ..chemical_collection_navigator_chm_cols_response import (
    ChemicalCollectionNavigatorChmColsResponse,
    ChemicalCollectionNavigatorChmColsResponseDict,
)
from ..chemical_collection_navigator_exp_cols_histo_response import (
    ChemicalCollectionNavigatorExpColsHistoResponse,
    ChemicalCollectionNavigatorExpColsHistoResponseDict,
)
from ..chemical_collection_navigator_exp_cols_response import (
    ChemicalCollectionNavigatorExpColsResponse,
    ChemicalCollectionNavigatorExpColsResponseDict,
)
from ..chemical_collection_navigator_exp_thmb_response import (
    ChemicalCollectionNavigatorExpThmbResponse,
    ChemicalCollectionNavigatorExpThmbResponseDict,
)
from ..chemical_collection_navigator_hzd_cols_histo_response import (
    ChemicalCollectionNavigatorHzdColsHistoResponse,
    ChemicalCollectionNavigatorHzdColsHistoResponseDict,
)
from ..chemical_collection_navigator_hzd_cols_response import (
    ChemicalCollectionNavigatorHzdColsResponse,
    ChemicalCollectionNavigatorHzdColsResponseDict,
)
from ..chemical_collection_navigator_hzd_thmb_response import (
    ChemicalCollectionNavigatorHzdThmbResponse,
    ChemicalCollectionNavigatorHzdThmbResponseDict,
)
from ..chemical_collection_navigator_tk_cols_histo_response import (
    ChemicalCollectionNavigatorTkColsHistoResponse,
    ChemicalCollectionNavigatorTkColsHistoResponseDict,
)
from ..chemical_collection_navigator_tk_cols_response import (
    ChemicalCollectionNavigatorTkColsResponse,
    ChemicalCollectionNavigatorTkColsResponseDict,
)
from ..chemical_collection_navigator_tk_thmb_response import (
    ChemicalCollectionNavigatorTkThmbResponse,
    ChemicalCollectionNavigatorTkThmbResponseDict,
)

ChemicalCollectionCatalogArrayResponse: TypeAlias = Annotated[
    (
        Annotated[ChemicalCollectionCatalogStandardResponse, Tag("standard")]
        | Annotated[ChemicalCollectionCatalogFullResponse, Tag("full")]
        | Annotated[ChemicalCollectionNavigatorChmColsHistoResponse, Tag("cipher-chm-cols-histo")]
        | Annotated[ChemicalCollectionNavigatorChmColsResponse, Tag("cipher-chm-cols")]
        | Annotated[ChemicalCollectionNavigatorExpColsResponse, Tag("cipher-exp-cols")]
        | Annotated[ChemicalCollectionNavigatorExpColsHistoResponse, Tag("cipher-exp-cols-histo")]
        | Annotated[ChemicalCollectionNavigatorExpThmbResponse, Tag("cipher-exp-thmb")]
        | Annotated[ChemicalCollectionNavigatorHzdColsHistoResponse, Tag("cipher-hzd-cols-histo")]
        | Annotated[ChemicalCollectionNavigatorHzdColsResponse, Tag("cipher-hzd-cols")]
        | Annotated[ChemicalCollectionNavigatorHzdThmbResponse, Tag("cipher-hzd-thmb")]
        | Annotated[ChemicalCollectionNavigatorTkColsHistoResponse, Tag("cipher-tk-cols-histo")]
        | Annotated[ChemicalCollectionNavigatorTkColsResponse, Tag("cipher-tk-cols")]
        | Annotated[ChemicalCollectionNavigatorTkThmbResponse, Tag("cipher-tk-thmb")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]

ChemicalCollectionCatalogArrayResponseDict: TypeAlias = (
    ChemicalCollectionCatalogStandardResponseDict
    | ChemicalCollectionCatalogFullResponseDict
    | ChemicalCollectionNavigatorChmColsHistoResponseDict
    | ChemicalCollectionNavigatorChmColsResponseDict
    | ChemicalCollectionNavigatorExpColsResponseDict
    | ChemicalCollectionNavigatorExpColsHistoResponseDict
    | ChemicalCollectionNavigatorExpThmbResponseDict
    | ChemicalCollectionNavigatorHzdColsHistoResponseDict
    | ChemicalCollectionNavigatorHzdColsResponseDict
    | ChemicalCollectionNavigatorHzdThmbResponseDict
    | ChemicalCollectionNavigatorTkColsHistoResponseDict
    | ChemicalCollectionNavigatorTkColsResponseDict
    | ChemicalCollectionNavigatorTkThmbResponseDict
)
