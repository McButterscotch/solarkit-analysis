# Exercises

You've seen how `homeowner_quote.py` uses `solarkit` to answer one homeowner's question.
Now you'll write two analyses yourself. Each one uses **the same SDK**, but for a different
user with a different question.

For each exercise, create a new `.py` file in this folder and use the same three parts as
the worked example: **Assumptions → Calculation → Report**.

> The SDK can't be changed. Everything specific to your situation goes in *your* script.

---

## Exercise 1: The energy cooperative's business case

**File:** `cooperative_business_case.py`

### The situation

The energy cooperative *Zon op Zuid* wants to put solar panels on the flat roof of a
distribution centre. They'll finance the project by selling shares to members.
The board asks you: *"Is this a good investment for our members?"*

### The data

| Assumption | Value |
|---|---|
| System size | 450 kWp |
| Specific yield | 900 kWh/kWp per year |
| Orientation factor | 0.90 (flat roof, east-west mounting) |
| Share sold to the building owner (PPA) | 60 % |
| PPA price | € 0.11 per kWh |
| Price for the rest, sold on the market | € 0.06 per kWh |
| Investment | € 360,000 |
| Yearly costs (insurance, maintenance, roof rent) | € 6,000 |
| Project lifetime | 15 years |
| Panel degradation | 0.5 % per year |
| Price of one share | € 250 |

### Questions to answer in your report

1. How much energy (MWh) does the project produce in year 1?
2. How much energy does it produce over the full 15 years?
3. What is the **net** income per year (revenue minus yearly costs)?
4. After how many years has the investment been earned back?
5. How many shares must the cooperative sell?
6. What is the simple yearly return per share (net income ÷ investment)?

### Hints

- You'll need `annual_yield_kwh`, `lifetime_yield_kwh`, `annual_savings_eur` and `payback_years`.
- `annual_savings_eur` was written with a homeowner in mind: "own use" and "export".
  Can you use it here? What do `self_consumption`, `buy_price` and `feed_in_price` mean
  for a cooperative?
- The yearly costs aren't part of any SDK function. Where do they belong?

---

## Exercise 2: The municipality's CO₂ report

**File:** `municipality_co2_report.py`

### The situation

The municipality has put solar panels on five of its own buildings. The city council agreed
on a target: **at least 150 tonnes of CO₂ avoided per year**. The alderman asks you:
*"Are we on track?"*

### The data

| Building | System size (kWp) | Orientation factor |
|---|---|---|
| Town hall | 120 | 0.95 |
| Sports hall | 210 | 0.90 |
| Primary school | 60 | 0.85 |
| Library | 35 | 1.00 |
| Works depot | 180 | 0.90 |

| Assumption | Value |
|---|---|
| Specific yield | 900 kWh/kWp per year |
| Emission factor (agreed in the climate plan) | 0.33 kg CO₂ per kWh |
| Council target | 150 tonnes CO₂ per year |

### Questions to answer in your report

1. What does each building produce per year (MWh), and how much CO₂ does it avoid?
2. What is the total CO₂ avoided?
3. Is the municipality on track to meet the target? Show this clearly in the report.

### Hints

- You'll need `annual_yield_kwh` and `co2_avoided_tonnes`.
- Five buildings means repeating the same calculation five times. How can you store the
  building data so that a loop does the work?
- `co2_avoided_tonnes` has no default emission factor. Why would the SDK designer make you
  pass it in every time?

---

## Bonus questions

Answer these once you've finished both exercises.

1. **What-if.** The feed-in price drops to € 0.00. Which of your scripts do you need to
   change? Did you need to touch the SDK?
2. **Reuse.** List each SDK function you used and which scripts used it.
   Which function was used in the most different ways?
3. **Missing method.** The cooperative also wants to know the *net present value* of the
   project. Should that be a new function in `solarkit`, or code in
   `cooperative_business_case.py`? What makes something belong in the SDK?
4. **Breaking it.** What happens if you call `annual_yield_kwh(450, 900, 1.2)`?
   Why is it useful that the SDK refuses this?
