from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListHtppCategoryErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListHtppCategoryError:
    def map(self, status_code: int, content: bytes) -> HazardListHtppCategoryErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_htpp_category_error_mapper: Final[
    ErrorMapper[HazardListHtppCategoryErrorBody]
] = _HazardListHtppCategoryError()
