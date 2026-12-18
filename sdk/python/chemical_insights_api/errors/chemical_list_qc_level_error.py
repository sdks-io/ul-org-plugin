from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalListQcLevelErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalListQcLevelError:
    def map(self, status_code: int, content: bytes) -> ChemicalListQcLevelErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_list_qc_level_error_mapper: Final[ErrorMapper[ChemicalListQcLevelErrorBody]] = _ChemicalListQcLevelError()
