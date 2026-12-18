from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

GetAllHelpContentErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _GetAllHelpContentError:
    def map(self, status_code: int, content: bytes) -> GetAllHelpContentErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


get_all_help_content_error_mapper: Final[ErrorMapper[GetAllHelpContentErrorBody]] = _GetAllHelpContentError()
