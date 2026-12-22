"""Unit tests for the main module."""

import pytest

from python_package_template.main import calculate_mean

pytestmark = pytest.mark.unit


def test_calculate_mean() -> None:
  assert calculate_mean([1.0, 2.0, 3.0]) == 2.0


def test_calculate_mean_single_value() -> None:
  assert calculate_mean([5.0]) == 5.0


def test_calculate_mean_negative_values() -> None:
  assert calculate_mean([-3.0, -2.0, -1.0]) == -2.0
