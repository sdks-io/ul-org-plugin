from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListFunctionCategoryDefinitionErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListFunctionCategoryDefinitionError:
    def map(self, status_code: int, content: bytes) -> ExposureListFunctionCategoryDefinitionErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_function_category_definition_error_mapper: Final[
    ErrorMapper[ExposureListFunctionCategoryDefinitionErrorBody]
] = _ExposureListFunctionCategoryDefinitionError()
