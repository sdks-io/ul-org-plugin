from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalBatchSearchCollectionChemicalByCollectionGroupsError:
    def map(self, status_code: int, content: bytes) -> ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_batch_search_collection_chemical_by_collection_groups_error_mapper: Final[
    ErrorMapper[ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody]
] = _ChemicalBatchSearchCollectionChemicalByCollectionGroupsError()
