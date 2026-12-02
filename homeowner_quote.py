"""Use case 1: an installer gives a homeowner a quote for solar panels.

This script is an APPLICATION of the solarkit SDK.
  * The SDK provides the methods (how to calculate yield, savings, payback).
  * This script provides the situation (this roof, this household, this contract)
    and decides which question to answer.

Every analysis script in this folder follows the same three steps:
  1. Assumptions  - the numbers that belong to THIS situation
  2. Calculation  - call SDK methods with those numbers
  3. Report       - present the answer to whoever asked the question
"""

from solarkit import annual_savings_eur, annual_yield_kwh, payback_years, system_size_kwp

# --- 1. Assumptions: this household's situation (not in the SDK!) --------
N_PANELS = 10
PANEL_WP = 430                     # watt-peak per panel
ROOF_ORIENTATION_FACTOR = 0.85     # east-west roof (1.0 = perfect south)
SPECIFIC_YIELD = 900               # kWh per kWp per year, central Netherlands
SELF_CONSUMPTION = 0.35            # share used at home; both work during the day
BUY_PRICE = 0.27                   # EUR/kWh, their energy contract
FEED_IN_PRICE = 0.05               # EUR/kWh paid for energy sent to the grid
QUOTE_PRICE_EUR = 4_800            # installed price

# --- 2. Calculation: every line uses a method from the SDK ---------------
kwp = system_size_kwp(N_PANELS, PANEL_WP)
kwh = annual_yield_kwh(kwp, SPECIFIC_YIELD, ROOF_ORIENTATION_FACTOR)
savings = annual_savings_eur(kwh, SELF_CONSUMPTION, BUY_PRICE, FEED_IN_PRICE)
payback = payback_years(QUOTE_PRICE_EUR, savings)

# --- 3. Report: what the homeowner wants to know -------------------------
print(f"QUOTE - {N_PANELS} panels on your roof")
print(f"  System size     : {kwp:.1f} kWp")
print(f"  Yearly yield    : {kwh:,.0f} kWh")
print(f"  Yearly savings  : EUR {savings:,.0f}")
print(f"  Price           : EUR {QUOTE_PRICE_EUR:,}")
print(f"  Earned back in  : {payback:.1f} years")
