from __future__ import annotations

from typing import Annotated, TypeAlias

from pydantic import Tag

from ...core import Unknown, WireDiscriminator
from ..collection_chemical_details_response import (
    CollectionChemicalDetailsResponse,
    CollectionChemicalDetailsResponseDict,
)
from ..collection_chemical_full_response import CollectionChemicalFullResponse, CollectionChemicalFullResponseDict
from ..collection_chemical_navigator_chm_cols_histo_response import (
    CollectionChemicalNavigatorChmColsHistoResponse,
    CollectionChemicalNavigatorChmColsHistoResponseDict,
)
from ..collection_chemical_navigator_chm_cols_response import (
    CollectionChemicalNavigatorChmColsResponse,
    CollectionChemicalNavigatorChmColsResponseDict,
)
from ..collection_chemical_navigator_exp_cols_histo_response import (
    CollectionChemicalNavigatorExpColsHistoResponse,
    CollectionChemicalNavigatorExpColsHistoResponseDict,
)
from ..collection_chemical_navigator_exp_cols_response import (
    CollectionChemicalNavigatorExpColsResponse,
    CollectionChemicalNavigatorExpColsResponseDict,
)
from ..collection_chemical_navigator_hzd_cols_histo_response import (
    CollectionChemicalNavigatorHzdColsHistoResponse,
    CollectionChemicalNavigatorHzdColsHistoResponseDict,
)
from ..collection_chemical_navigator_hzd_cols_response import (
    CollectionChemicalNavigatorHzdColsResponse,
    CollectionChemicalNavigatorHzdColsResponseDict,
)
from ..collection_chemical_navigator_tk_cols_histo_response import (
    CollectionChemicalNavigatorTkColsHistoResponse,
    CollectionChemicalNavigatorTkColsHistoResponseDict,
)
from ..collection_chemical_navigator_tk_cols_response import (
    CollectionChemicalNavigatorTkColsResponse,
    CollectionChemicalNavigatorTkColsResponseDict,
)

CollectionChemicalByCichemResponse: TypeAlias = Annotated[
    (
        Annotated[CollectionChemicalFullResponse, Tag("full")]
        | Annotated[CollectionChemicalDetailsResponse, Tag("chemicaldetails")]
        | Annotated[CollectionChemicalNavigatorChmColsResponse, Tag("cipher-chm-cols")]
        | Annotated[CollectionChemicalNavigatorChmColsHistoResponse, Tag("cipher-chm-cols-histo")]
        | Annotated[CollectionChemicalNavigatorExpColsResponse, Tag("cipher-exp-cols")]
        | Annotated[CollectionChemicalNavigatorExpColsHistoResponse, Tag("cipher-exp-cols-histo")]
        | Annotated[CollectionChemicalNavigatorHzdColsResponse, Tag("cipher-hzd-cols")]
        | Annotated[CollectionChemicalNavigatorHzdColsHistoResponse, Tag("cipher-hzd-cols-histo")]
        | Annotated[CollectionChemicalNavigatorTkColsResponse, Tag("cipher-tk-cols")]
        | Annotated[CollectionChemicalNavigatorTkColsHistoResponse, Tag("cipher-tk-cols-histo")]
        | Unknown
    ),
    WireDiscriminator("projection"),
]
"""Collection-chemical row looked up by cichem id; the projection property selects the variant"""

CollectionChemicalByCichemResponseDict: TypeAlias = (
    CollectionChemicalFullResponseDict
    | CollectionChemicalDetailsResponseDict
    | CollectionChemicalNavigatorChmColsResponseDict
    | CollectionChemicalNavigatorChmColsHistoResponseDict
    | CollectionChemicalNavigatorExpColsResponseDict
    | CollectionChemicalNavigatorExpColsHistoResponseDict
    | CollectionChemicalNavigatorHzdColsResponseDict
    | CollectionChemicalNavigatorHzdColsHistoResponseDict
    | CollectionChemicalNavigatorTkColsResponseDict
    | CollectionChemicalNavigatorTkColsHistoResponseDict
)
