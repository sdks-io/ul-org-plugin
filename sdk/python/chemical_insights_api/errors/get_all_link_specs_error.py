from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

GetAllLinkSpecsErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _GetAllLinkSpecsError:
    def map(self, status_code: int, content: bytes) -> GetAllLinkSpecsErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


get_all_link_specs_error_mapper: Final[ErrorMapper[GetAllLinkSpecsErrorBody]] = _GetAllLinkSpecsError()
