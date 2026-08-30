# us-zip-area-dataset
Full legal ZIP + Area Code dataset for OmniToolkit

---

## Tax Module – Tax Calculator

The `tax/` directory contains the **OmniToolkit Tax Calculator** – a zero-dependency
Python module that looks up US sales-tax rates by ZIP code or state abbreviation.

### Data sources (open / public)

| Source | What it provides |
|---|---|
| [Tax Foundation 2024 State Sales Tax Rates](https://taxfoundation.org/data/all/state/2024-sales-taxes/) | State + average local rates for all 50 states, DC, and territories |
| `curated_us_zips.csv` (this repo) | ZIP → city / state / county mapping |
| Public CSV mirror (fetched at runtime if network is available) | Latest annual update of the same figures |

### Quick start

```python
from tax import TaxCalculator

calc = TaxCalculator()          # fetches live rates if online, falls back to bundled data

# Look up rates for a ZIP code
info = calc.rate_for_zip("90210")
# {'zip': '90210', 'city': 'Beverly Hills', 'state': 'CA',
#  'county': 'Los Angeles', 'state_rate': 0.0725,
#  'avg_local_rate': 0.0125, 'combined_rate': 0.085}

# Look up rates by state abbreviation
info = calc.rate_for_state("TX")
# {'state': 'TX', 'state_rate': 0.0625, 'avg_local_rate': 0.0195, 'combined_rate': 0.082}

# Calculate tax on a purchase
result = calc.calculate(amount=100.00, zip_code="90210")
# {'amount': 100.0, 'tax': 8.5, 'total': 108.5, 'rate': 0.085, ...}

result = calc.calculate(amount=250.00, state_code="TX")
# {'amount': 250.0, 'tax': 20.5, 'total': 270.5, 'rate': 0.082, ...}

# List all supported state codes
calc.list_states()
```

### API reference

| Method | Description |
|---|---|
| `TaxCalculator(use_live_rates=True)` | Instantiate. Pass `use_live_rates=False` for offline/test use. |
| `rate_for_zip(zip_code)` | Returns rate dict for a 5-digit ZIP code. |
| `rate_for_state(state_code)` | Returns rate dict for a 2-letter state abbreviation. |
| `calculate(amount, zip_code=None, state_code=None)` | Returns tax breakdown for a purchase amount. |
| `list_states()` | Returns sorted list of available state codes. |
