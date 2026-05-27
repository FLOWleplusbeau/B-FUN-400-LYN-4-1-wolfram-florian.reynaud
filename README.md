<div align="center">

# wolfram
### Epitech - Functional Programming | Year 2

![Language](https://img.shields.io/badge/language-Haskell-blue?style=for-the-badge)
![Year](https://img.shields.io/badge/year-2025-lightgrey?style=for-the-badge)
![Grade](https://img.shields.io/badge/grade-21%2F21_tests-brightgreen?style=for-the-badge)

</div>

Wolfram cellular automaton simulator in Haskell. Given a rule number (0–255) and display options, it generates and prints successive generations of a 1D cellular automaton starting from a single live cell.

## How it works

```
app/
  Main.hs       entry point: parse args, run wolfram, display
src/
  Conf.hs       Conf record, CLI flag parsing, validation
  Wolfram.hs    cell generation logic, display
```

The universe is represented as a `Gen` type holding two infinite lists — one for cells to the left of the origin, one for the right. Both are initialized with `repeat Dead` except for the origin cell (`Alive`), and both grow lazily as new generations are computed.

`nextGen` applies the rule to the full bidirectional generation. `generateR` and `generateL` walk their respective sides, computing each cell's value with `applyRule`: it converts a three-cell neighborhood to an index (0–7) and checks whether that bit is set in the rule number using `testBit`.

`wolfram conf` returns an infinite lazy list of generations via `iterate`. `display` slices it with `drop (getStart conf)` and optionally `take n`, then calls `printGen` on each generation.

## Build & Run

```bash
make
./wolfram --rule <N> [--start <line>] [--lines <n>] [--window <width>] [--move <offset>]
```

```bash
./wolfram --rule 30 --lines 10 --window 40
./wolfram --rule 110 --lines 20 --window 60
./wolfram --rule 90 --start 5 --lines 5 --window 50 --move 2
```

`--rule` is required (0–255). `--window` defaults to 80, `--start` to 0, `--move` to 0. `--lines` is optional — without it, generation continues indefinitely.

## A few things worth noting

The bidirectional infinite list design is the interesting part. Rather than a finite array that needs to grow, both sides are Haskell lazy lists — `repeat Dead` is a valid infinite structure, and `take` on it only forces as many cells as actually needed for display. This makes the window/move logic in `printGen` clean: just `take` the right slice from each side.

`neighborhoodToIndex` encodes the three-cell neighborhood as a 3-bit integer (`4*l + 2*c + r`), matching Wolfram's standard convention. `testBit rule idx` then checks the corresponding bit of the rule byte directly — no lookup table needed.

The `Conf` module keeps validation separate from parsing. `getOpts` recurses through `[String]` pairs with pattern matching on flag names, building up the record. `validate` runs last and returns `Nothing` if any required field is missing or out of range (rule must be 0–255, start must be non-negative).

---

Built as part of my Epitech curriculum (Promo 2028, Lyon).
Check the rest of my projects at [github.com/FLOWleplusbeau](https://github.com/FLOWleplusbeau).
