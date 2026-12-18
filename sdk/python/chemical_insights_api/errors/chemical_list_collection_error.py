from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalListCollectionErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalListCollectionError:
    def map(self, status_code: int, content: bytes) -> ChemicalListCollectionErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_list_collection_error_mapper: Final[
    ErrorMapper[ChemicalListCollectionErrorBody]
] = _ChemicalListCollectionError()
