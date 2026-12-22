"""Sample Python module demonstrating NumPy usage."""

import numpy as np


def calculate_mean(values: list[float]) -> float:
  """Calculate the arithmetic mean of the given values."""
  return float(np.mean(values))
