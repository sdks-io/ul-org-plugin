from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalListDetailErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalListDetailError:
    def map(self, status_code: int, content: bytes) -> ChemicalListDetailErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_list_detail_error_mapper: Final[ErrorMapper[ChemicalListDetailErrorBody]] = _ChemicalListDetailError()
