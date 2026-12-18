from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalSearchChemicalByStartWithErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalSearchChemicalByStartWithError:
    def map(self, status_code: int, content: bytes) -> ChemicalSearchChemicalByStartWithErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_search_chemical_by_start_with_error_mapper: Final[
    ErrorMapper[ChemicalSearchChemicalByStartWithErrorBody]
] = _ChemicalSearchChemicalByStartWithError()
