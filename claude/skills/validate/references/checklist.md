# /validate — detailed procedure

Run against the **actual** data, not the spec's description of it. Report each as PASS/FAIL with
the evidence (the printed value), then commit only if all green.

## 1. Columns & families exist
```python
import pandas as pd
df = pd.read_parquet(TABLE)          # or read_csv — see check 4
need_cols = [...]                    # every column the spec/notebook references
need_fam  = [...]                    # every FAMILIES value it filters on
miss_c = [c for c in need_cols if c not in df.columns]
miss_f = [f for f in need_fam  if f not in df['family'].unique()]
assert not miss_c, f"missing columns: {miss_c}"
assert not miss_f, f"missing families: {miss_f}"
```

## 2. Filter completeness (the masp2 bug)
An entity excluded from screening MUST also be excluded from site-feature validation, or `n`
and jackknife inclusion are wrong.
```python
excluded = {"masp2"}
assert excluded.isdisjoint(set(screening_ids)),      "excluded entity leaked into screening"
assert excluded.isdisjoint(set(site_feature_ids)),   "excluded entity leaked into site-features"
assert n_used == len(all_ids) - len(excluded),       f"n mismatch: {n_used}"
```

## 3. Box / PBC sanity
```python
expected = estimate_box_from_n_beads(...)   # nm
ratio = actual_box / expected
assert ratio < 2.0, f"box {actual_box:.1f} nm is {ratio:.1f}× expected — likely PBC-broken"
```
Flag, refuse to proceed, and report — do not silently continue.

## 4. Parser per file type
- `.parquet` → `read_parquet`; `.csv`/`.tsv` → `read_csv(sep=...)`; never point a CSV reader at
  `README.md`, a log, or a `.md`.
- Sniff first: print `open(path).readline()` and confirm it looks like the format before parsing.

## 5. Files present on disk (the 23-missing crash; also the #1 Command-Failed cause)
```bash
missing=0
while read s; do [ -f "traj/$s.xtc" ] || { echo "MISSING $s"; missing=$((missing+1)); }; done < systems.txt
echo "$missing missing"     # decide: skip-with-log vs abort — never crash mid-pass
```

## 6. Negative controls genuinely randomized
Confirm controls are permuted/shuffled with a real RNG, not a periodic rotation of the sequence
(a cyclic shift preserves structure and inflates the "control"). Print a few and eyeball.

## 7. Acceptance count matches schema
```python
assert acceptance_expected_ncols == len(df.columns), \
    f"stale acceptance count {acceptance_expected_ncols} vs {len(df.columns)}"
```
Update the acceptance count whenever you add/remove a column.

## Independent verification (optional, parallel-safe)
Because parallel sessions are common here, you can dispatch a subagent:
> "Independently re-verify box/PBC sanity, column+family presence, and on-disk file presence
> for `<build>`. Report each PASS/FAIL with the printed evidence. Do not edit anything."
