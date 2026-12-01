# Dynamic slicing results (3 real Ibex bugs)

Tokens until the root-cause line becomes visible (o200k tokenizer, same accounting as `slice.py`).

| bug (fix line) | design | static cone k=1..3 | why-slice (`--prune --symptom iface`) | **value replacement (`--repair`)** | cycles back |
|---|---|---|---|---|---|
| Zcmp `aad1b847` (if_stage:418) | 198k | 46k–54k | 24.5k | **6.4k** | 9 |
| minstret stall `b7d62a24` (wb_stage:158) | 199k | 57k–65k | 13.9k | **3.3k** | 1 |
| minstret write `64184334` (id_stage:1081) | 199k | 91k (k≥2) | 26.8k | **5.0k** | 4 |

Files: `<bug>_prunesymptomiface.json`, `<bug>_repair.json`.
- Zcmp: `results/dyn/zcmp_repair.json`.
- Stall: build `b58952d7f7___WritebackStage=1_vcd`, VCD `stall_bug.vcd`.
- Write: build `b7d62a2438___WritebackStage=1_vcd`, VCD `write_bug.vcd`.

Each JSON has the symptom, the chain head (file:line, kind, cycles back), terminals and
engine statistics.
