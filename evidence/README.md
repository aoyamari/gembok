# Evidence

Raw results behind the claims in the main README. Collected on 2026-12-01 (UTC) with gno v1.8.0
(local tools) against gnodev and the Onyx testnet (`onyx-1`, VM v1.8.0-rc.1). `<A>` stands for the
deployer address `g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e`; `<ns>` in the logs is the namespace of the
network the log comes from.

| File | What it is |
|---|---|
| `matrix.md` | The attack matrix table used in the main README: expected result, `gno test`, gnodev, Onyx. |
| `onyx/results.tsv`, `onyx/<id>.log` | One real transaction per row on Onyx, sent with `-simulate skip`. Each log has the block height, tx hash, gas, the state of `brankas` and `ceroboh` before and after, and the full `gnokey` output. |
| `gnodev/results.tsv`, `gnodev/<id>.log` | The same matrix on a local gnodev chain (plus `results-D1-D2.tsv` for the deploy-time attacks). |
| `onyx-gpas-D1-D2.txt` | gpas verdicts for the two deliberately broken packages (`ujipun`, `ujitulis`). Both say `does not compile`. |
| `onyx-storage.txt` | `vm/qstorage` for the six deployed packages: bytes stored and storage deposit, after the matrix ran. |
| `gas.tsv` | Gas per mutation and per transaction from `r/timbang`, under `gno test` and on gnodev. |
| `gas-guard-v1-vs-v2.txt` | Why the guard no longer calls `chain.SplitPkgSubPath`: per-call probes and before/after numbers (`gno test`). |
| `onyx-frontpage-links.txt` | HTTP status of the front page `r/<A>/gembok` on Onyx and of every link in its `Render()`, checked right after it went live. |
| `render/` | What gnoweb showed: the three demo realms on gnodev before and after the matrix, and `brankas`/`ceroboh` on Onyx after it. |

In `results.tsv`, `tx` is `OK` when the transaction succeeded and `FAILED` when it was refused (an
expected outcome for most attacks); `state` says whether the rendered state of the two victim realms
changed. R1–R4 have no height on Onyx: MsgRun was rejected before reaching a block (`run_submitters`).
D1 and D2 show `OK` on Onyx because, under its `inert` code-submission policy, the deploy transaction is
accepted and the package is then rejected by gpas.

The `gno test` column comes from the golden output of
`p/gembok/filetests/z3_matrix_filetest.gno` (plus `z2` and `z5` for D1 and D2). Run `gno test ./p/gembok`
to reproduce it.
