from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalBatchSearchCollectionByIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalBatchSearchCollectionByIdError:
    def map(self, status_code: int, content: bytes) -> ChemicalBatchSearchCollectionByIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_batch_search_collection_by_id_error_mapper: Final[
    ErrorMapper[ChemicalBatchSearchCollectionByIdErrorBody]
] = _ChemicalBatchSearchCollectionByIdError()
