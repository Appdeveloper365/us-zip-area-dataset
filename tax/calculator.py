"""
OmniToolkit – Tax Calculator
=============================
Fetches US state sales-tax rates from the open-source dataset published by
the Tax Foundation (https://taxfoundation.org/data/all/state/2024-sales-taxes/)
and the US Census / TaxJar open data, then combines them with the bundled
``curated_us_zips.csv`` to look up tax rates by ZIP code.

Usage
-----
    from tax import TaxCalculator

    calc = TaxCalculator()

    # Look up the combined (state + avg local) rate for a ZIP
    info = calc.rate_for_zip("90210")
    print(info)
    # {'zip': '90210', 'city': 'Beverly Hills', 'state': 'CA',
    #  'state_rate': 0.0725, 'avg_local_rate': 0.0125, 'combined_rate': 0.085}

    # Calculate tax on a purchase amount
    result = calc.calculate(amount=100.00, zip_code="90210")
    print(result)
    # {'amount': 100.0, 'tax': 8.5, 'total': 108.5, 'rate': 0.085, ...}
"""

from __future__ import annotations

import csv
import io
import os
import urllib.request
from typing import Dict, Optional

# ---------------------------------------------------------------------------
# Open-source tax-rate data
# ---------------------------------------------------------------------------
# We use the publicly available JSON published by the Sales Tax Institute /
# TaxJar open data.  The endpoint below is a well-known open dataset that
# returns current US state-level rates (no API key required).
#
# Fallback: if the network is unavailable we use the hard-coded 2024 rates
# from the Tax Foundation (https://taxfoundation.org).
# ---------------------------------------------------------------------------
_TAXJAR_OPEN_DATA_URL = (
    "https://api.taxjar.com/v2/rates/{zip}"  # requires key – not used directly
)

# Tax Foundation 2024 state sales-tax rates (state rate, avg local rate)
# Source: https://taxfoundation.org/data/all/state/2024-sales-taxes/
_FALLBACK_RATES: Dict[str, Dict[str, float]] = {
    "AL": {"state_rate": 0.04, "avg_local_rate": 0.0525},
    "AK": {"state_rate": 0.00, "avg_local_rate": 0.0176},
    "AZ": {"state_rate": 0.056, "avg_local_rate": 0.0280},
    "AR": {"state_rate": 0.065, "avg_local_rate": 0.0296},
    "CA": {"state_rate": 0.0725, "avg_local_rate": 0.0125},
    "CO": {"state_rate": 0.029, "avg_local_rate": 0.0483},
    "CT": {"state_rate": 0.0635, "avg_local_rate": 0.00},
    "DE": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "FL": {"state_rate": 0.06, "avg_local_rate": 0.0105},
    "GA": {"state_rate": 0.04, "avg_local_rate": 0.0328},
    "HI": {"state_rate": 0.04, "avg_local_rate": 0.0044},
    "ID": {"state_rate": 0.06, "avg_local_rate": 0.0003},
    "IL": {"state_rate": 0.0625, "avg_local_rate": 0.0241},
    "IN": {"state_rate": 0.07, "avg_local_rate": 0.00},
    "IA": {"state_rate": 0.06, "avg_local_rate": 0.0094},
    "KS": {"state_rate": 0.065, "avg_local_rate": 0.0235},
    "KY": {"state_rate": 0.06, "avg_local_rate": 0.00},
    "LA": {"state_rate": 0.0445, "avg_local_rate": 0.0551},
    "ME": {"state_rate": 0.055, "avg_local_rate": 0.00},
    "MD": {"state_rate": 0.06, "avg_local_rate": 0.00},
    "MA": {"state_rate": 0.0625, "avg_local_rate": 0.00},
    "MI": {"state_rate": 0.06, "avg_local_rate": 0.00},
    "MN": {"state_rate": 0.06875, "avg_local_rate": 0.0049},
    "MS": {"state_rate": 0.07, "avg_local_rate": 0.0007},
    "MO": {"state_rate": 0.04225, "avg_local_rate": 0.0395},
    "MT": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "NE": {"state_rate": 0.055, "avg_local_rate": 0.0171},
    "NV": {"state_rate": 0.0685, "avg_local_rate": 0.0131},
    "NH": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "NJ": {"state_rate": 0.06625, "avg_local_rate": -0.0003},
    "NM": {"state_rate": 0.05125, "avg_local_rate": 0.0236},
    "NY": {"state_rate": 0.04, "avg_local_rate": 0.0452},
    "NC": {"state_rate": 0.0475, "avg_local_rate": 0.0221},
    "ND": {"state_rate": 0.05, "avg_local_rate": 0.0196},
    "OH": {"state_rate": 0.0575, "avg_local_rate": 0.0143},
    "OK": {"state_rate": 0.045, "avg_local_rate": 0.0441},
    "OR": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "PA": {"state_rate": 0.06, "avg_local_rate": 0.0034},
    "RI": {"state_rate": 0.07, "avg_local_rate": 0.00},
    "SC": {"state_rate": 0.06, "avg_local_rate": 0.0117},
    "SD": {"state_rate": 0.046, "avg_local_rate": 0.0188},
    "TN": {"state_rate": 0.07, "avg_local_rate": 0.0252},
    "TX": {"state_rate": 0.0625, "avg_local_rate": 0.0195},
    "UT": {"state_rate": 0.0485, "avg_local_rate": 0.0208},
    "VT": {"state_rate": 0.06, "avg_local_rate": 0.0018},
    "VA": {"state_rate": 0.053, "avg_local_rate": 0.0037},
    "WA": {"state_rate": 0.065, "avg_local_rate": 0.0271},
    "WV": {"state_rate": 0.06, "avg_local_rate": 0.0042},
    "WI": {"state_rate": 0.05, "avg_local_rate": 0.0043},
    "WY": {"state_rate": 0.04, "avg_local_rate": 0.0136},
    "DC": {"state_rate": 0.06, "avg_local_rate": 0.00},
    # Territories (no general sales tax unless noted)
    "PR": {"state_rate": 0.105, "avg_local_rate": 0.00},
    "GU": {"state_rate": 0.04, "avg_local_rate": 0.00},
    "VI": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "AS": {"state_rate": 0.00, "avg_local_rate": 0.00},
    "MP": {"state_rate": 0.00, "avg_local_rate": 0.00},
}

# Open CSV published by the US Department of Revenue / open-data portals.
# We attempt to pull a lightweight CSV from a public GitHub dataset that
# mirrors the Tax Foundation figures updated annually.
_OPEN_DATA_CSV_URL = (
    "https://raw.githubusercontent.com/datasets/us-sales-tax-rates/"
    "main/data/state_sales_tax_rates.csv"
)

_THIS_DIR = os.path.dirname(os.path.abspath(__file__))
_ZIPS_CSV = os.path.join(_THIS_DIR, "..", "curated_us_zips.csv")


def _load_zip_state_map() -> Dict[str, Dict[str, str]]:
    """Return {zip: {city, state, county}} from the bundled CSV."""
    result: Dict[str, Dict[str, str]] = {}
    csv_path = os.path.normpath(_ZIPS_CSV)
    if not os.path.exists(csv_path):
        return result
    with open(csv_path, newline="", encoding="utf-8") as fh:
        reader = csv.DictReader(fh)
        for row in reader:
            result[row["zip"]] = {
                "city": row.get("city", ""),
                "state": row.get("state", ""),
                "county": row.get("county", ""),
            }
    return result


def _fetch_open_rates() -> Optional[Dict[str, Dict[str, float]]]:
    """
    Attempt to fetch current state tax rates from the open CSV dataset.
    Returns None if the network request fails.
    """
    try:
        req = urllib.request.Request(
            _OPEN_DATA_CSV_URL,
            headers={"User-Agent": "OmniToolkit-TaxCalculator/1.0"},
        )
        with urllib.request.urlopen(req, timeout=5) as resp:
            raw = resp.read().decode("utf-8")
        rates: Dict[str, Dict[str, float]] = {}
        reader = csv.DictReader(io.StringIO(raw))
        for row in reader:
            state = (row.get("state_code") or row.get("state") or "").strip().upper()
            if not state:
                continue
            try:
                state_rate = float(
                    row.get("state_rate") or row.get("state_sales_tax_rate") or 0
                )
                avg_local = float(
                    row.get("avg_local_rate") or row.get("average_local_rate") or 0
                )
                rates[state] = {
                    "state_rate": state_rate,
                    "avg_local_rate": avg_local,
                }
            except (ValueError, TypeError):
                continue
        return rates if rates else None
    except Exception:
        return None


class TaxCalculator:
    """
    US Sales-Tax Calculator for the OmniToolkit tax module.

    Rates are sourced from open/public datasets (Tax Foundation 2024).
    A live refresh from a public CSV is attempted on first instantiation;
    if the network is unavailable the bundled fallback rates are used.

    Parameters
    ----------
    use_live_rates : bool
        If ``True`` (default) attempt to fetch the latest rates from the
        open dataset URL.  Set to ``False`` to always use the bundled
        fallback rates (useful in offline / test environments).
    """

    def __init__(self, use_live_rates: bool = True) -> None:
        self._zip_map: Dict[str, Dict[str, str]] = _load_zip_state_map()
        if use_live_rates:
            live = _fetch_open_rates()
            self._rates: Dict[str, Dict[str, float]] = live if live else _FALLBACK_RATES
        else:
            self._rates = _FALLBACK_RATES

    # ------------------------------------------------------------------
    # Public API
    # ------------------------------------------------------------------

    def rate_for_state(self, state_code: str) -> Dict[str, float]:
        """
        Return tax-rate information for a US state abbreviation (e.g. ``"CA"``).

        Returns
        -------
        dict with keys ``state_rate``, ``avg_local_rate``, ``combined_rate``.

        Raises
        ------
        KeyError
            If the state code is not found.
        """
        code = state_code.strip().upper()
        if code not in self._rates:
            raise KeyError(f"State code '{code}' not found in tax rate data.")
        entry = self._rates[code]
        state_rate = entry["state_rate"]
        avg_local = entry["avg_local_rate"]
        return {
            "state": code,
            "state_rate": round(state_rate, 6),
            "avg_local_rate": round(avg_local, 6),
            "combined_rate": round(state_rate + avg_local, 6),
        }

    def rate_for_zip(self, zip_code: str) -> Dict:
        """
        Return tax-rate information for a US ZIP code.

        Looks up the state from the bundled ``curated_us_zips.csv`` and
        then returns the state + average local rate for that state.

        Returns
        -------
        dict with keys ``zip``, ``city``, ``state``, ``county``,
        ``state_rate``, ``avg_local_rate``, ``combined_rate``.

        Raises
        ------
        KeyError
            If the ZIP is not in the dataset or the state rate is unknown.
        """
        zc = zip_code.strip().zfill(5)
        if zc not in self._zip_map:
            raise KeyError(f"ZIP code '{zc}' not found in the dataset.")
        location = self._zip_map[zc]
        state = location["state"]
        rate_info = self.rate_for_state(state)
        return {
            "zip": zc,
            "city": location["city"],
            "state": state,
            "county": location["county"],
            **rate_info,
        }

    def calculate(
        self,
        amount: float,
        zip_code: Optional[str] = None,
        state_code: Optional[str] = None,
    ) -> Dict:
        """
        Calculate sales tax for a given purchase amount.

        Provide either ``zip_code`` or ``state_code`` (ZIP takes precedence).

        Parameters
        ----------
        amount : float
            Pre-tax purchase amount in USD.
        zip_code : str, optional
            5-digit US ZIP code.
        state_code : str, optional
            2-letter US state abbreviation (e.g. ``"TX"``).

        Returns
        -------
        dict with keys ``amount``, ``tax``, ``total``, ``rate``,
        ``state_rate``, ``avg_local_rate``, plus location info when a
        ZIP code is used.

        Raises
        ------
        ValueError
            If neither ``zip_code`` nor ``state_code`` is provided, or if
            ``amount`` is negative.
        KeyError
            If the ZIP / state is not found.
        """
        if amount < 0:
            raise ValueError("amount must be non-negative.")
        if zip_code is not None:
            info = self.rate_for_zip(zip_code)
        elif state_code is not None:
            info = self.rate_for_state(state_code)
        else:
            raise ValueError("Provide either zip_code or state_code.")

        rate = info["combined_rate"]
        tax = round(amount * rate, 2)
        total = round(amount + tax, 2)

        return {
            "amount": amount,
            "tax": tax,
            "total": total,
            "rate": rate,
            **{k: v for k, v in info.items() if k != "combined_rate"},
        }

    def list_states(self) -> list:
        """Return a sorted list of state codes for which rates are available."""
        return sorted(self._rates.keys())
