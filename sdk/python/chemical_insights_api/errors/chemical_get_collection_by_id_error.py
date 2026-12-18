from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalGetCollectionByIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalGetCollectionByIdError:
    def map(self, status_code: int, content: bytes) -> ChemicalGetCollectionByIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_get_collection_by_id_error_mapper: Final[
    ErrorMapper[ChemicalGetCollectionByIdErrorBody]
] = _ChemicalGetCollectionByIdError()
