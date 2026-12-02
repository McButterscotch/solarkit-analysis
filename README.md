# solarkit analysis

In this folder you **use** an SDK instead of building one.

[`solarkit`](https://github.com/McButterscotch/solarkit) is a small Python package that
stores *methods* for solar calculations: yield, savings, payback, CO₂.
It doesn't know who you are or what question you're answering. That part is up to you.

| Lives in the SDK (`solarkit`) | Lives in your analysis (this folder) |
|---|---|
| *How* to calculate | *What* to calculate and *why* |
| `annual_yield_kwh(kwp, specific_yield, orientation_factor)` | "This roof is 4.3 kWp and faces east-west" |
| Written once, tested, shared | Written by you, for your situation |

## 1. Set up

You need Python 3.9 or newer and git.

```bash
cd solarkit-analysis
source setup.sh
```

[`setup.sh`](setup.sh) creates a `.venv`, activates it, installs everything in
`requirements.txt` and checks that `solarkit` can be imported.
Use `source` rather than `./setup.sh` so you stay inside the `.venv` afterwards.
It's safe to run again.

<details>
<summary>Prefer to do it by hand, or on Windows?</summary>

```bash
python3 -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```
</details>

`requirements.txt` contains a single line that installs the SDK straight from GitHub:

```
solarkit @ git+ssh://git@github.com/McButterscotch/solarkit.git
```

You can also install it on its own:

```bash
pip install git+ssh://git@github.com/McButterscotch/solarkit.git
```

Check that it works:

```bash
python -c "import solarkit; print(solarkit.__all__)"
```

## 2. Worked example: the homeowner quote

Open [`homeowner_quote.py`](homeowner_quote.py) and run it:

```bash
python homeowner_quote.py
```

The script has three parts. Every analysis you write should follow the same pattern:

1. **Assumptions**: the numbers that belong to *this* situation
2. **Calculation**: calls to `solarkit` methods
3. **Report**: the answer, written for whoever asked the question

Try it out: change `FEED_IN_PRICE` to `0.0` and run the script again.
What happens to the payback time? Notice that you changed your *application*.
The SDK stayed exactly the same.

## 3. Your turn

Work through [`EXERCISES.md`](EXERCISES.md). You'll write two analyses of your own
with the same SDK.

## Tips

- Read what a function expects: `python -c "import solarkit; help(solarkit.lifetime_yield_kwh)"`
- The function overview is in the [solarkit README](https://github.com/McButterscotch/solarkit#whats-inside).
- If you get a `ValueError`, read the message. The SDK is telling you an input makes no sense.
