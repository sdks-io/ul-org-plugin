from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalSearchCollectionChemicalByCollectionIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalSearchCollectionChemicalByCollectionIdError:
    def map(self, status_code: int, content: bytes) -> ChemicalSearchCollectionChemicalByCollectionIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_search_collection_chemical_by_collection_id_error_mapper: Final[
    ErrorMapper[ChemicalSearchCollectionChemicalByCollectionIdErrorBody]
] = _ChemicalSearchCollectionChemicalByCollectionIdError()
