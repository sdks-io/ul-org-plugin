from __future__ import annotations

from pydantic import Field
from typing_extensions import NotRequired, TypedDict

from ..core import UNSET, Optional, SdkBaseModel
from .enums.error_code import ErrorCodeOrStr


class ProblemDetailError(SdkBaseModel):
    """RFC 9457 problem details returned for every error response, with media type application/problem+json. Additional
    members may be added in the future."""

    type_: Optional[str] = Field(default=UNSET, alias="type")
    """URI reference identifying the problem type."""

    title: Optional[str] = UNSET
    """Short, human-readable summary of the problem type."""

    status: Optional[int] = UNSET
    """HTTP status code of the response."""

    detail: Optional[str] = UNSET
    """Human-readable explanation specific to this occurrence of the problem."""

    instance: Optional[str] = UNSET
    """URI reference identifying the request that caused the problem."""

    error_code: Optional[ErrorCodeOrStr] = Field(default=UNSET, alias="errorCode")
    """Stable machine-readable error code."""

    invalid_value: Optional[str] = Field(default=UNSET, alias="invalidValue")
    """Rejected input value; present on projection errors."""

    allowed_values: Optional[list[str]] = Field(default=UNSET, alias="allowedValues")
    """Accepted values for the rejected input; present on projection errors."""


class ProblemDetailErrorDict(TypedDict):
    type_: NotRequired[str]
    title: NotRequired[str]
    status: NotRequired[int]
    detail: NotRequired[str]
    instance: NotRequired[str]
    error_code: NotRequired[ErrorCodeOrStr]
    invalid_value: NotRequired[str]
    allowed_values: NotRequired[list[str]]
