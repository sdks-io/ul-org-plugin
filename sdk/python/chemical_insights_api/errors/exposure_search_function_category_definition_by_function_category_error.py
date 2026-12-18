from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError:
    def map(
        self, status_code: int, content: bytes
    ) -> ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_function_category_definition_by_function_category_error_mapper: Final[
    ErrorMapper[ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody]
] = _ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError()
