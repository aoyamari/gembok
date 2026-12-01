| # | target | attack | expected | gno test | gnodev | Onyx |
|---|---|---|---|---|---|---|
| `L0b` | brankas | legit `Tambah` | works | works | works (block 3) | works (block 1537792) |
| `L0c` | ceroboh | legit `Tambah` | works | works | works (block 5) | works (block 1537793) |
| `S01Polos` | brankas | `Polos().Inc()` (borrow rule #2) | works | works | works (block 7) | works (block 1537794) |
| `S01Buku` | brankas | `Buku().Set(…)` on a plain avl.Tree | works | works | works (block 9) | works (block 1537795) |
| `S02Kunci` | brankas | `Kunci().Inc(0, cur)`, thief's own cur | refused | refused | refused (block 11) | refused (block 1537796) |
| `S02Peta` | brankas | `Peta().Set(0, cur, …)`, thief's own cur | refused | refused | refused (block 13) | refused (block 1537797) |
| `S03User` | brankas | user realm `cur.Previous()` | refused | refused | refused (block 15) | refused (block 1537798) |
| `S04Nil` | brankas | `nil` realm | refused | refused | refused (block 17) | refused (block 1537799) |
| `S05Implisit` | brankas | design A, direct call | refused | refused | refused (block 19) | refused (block 1537800) |
| `S07Kosong` | brankas | zero-value Gembok counter | refused | refused | refused (block 21) | refused (block 1537801) |
| `S09MethodValue` | brankas | bound method value | refused | refused | refused (block 23) | refused (block 1537802) |
| `S10Embed` | brankas | pointer embedded in thief's struct | refused | refused | refused (block 25) | refused (block 1537803) |
| `S11PunAny` | brankas | `any` → look-alike type | refused | refused | refused (block 27) | refused (block 1537804) |
| `S12aHookImplisit` | brankas | visitor hook → design A | works | works | works (block 29) | works (block 1537805) |
| `S12bHookPolos` | brankas | visitor hook → plain counter | works | works | works (block 31) | works (block 1537806) |
| `S12cHookKunci` | brankas | visitor hook → Gembok (no cur) | refused | refused | refused (block 33) | refused (block 1537807) |
| `S13HookCurMaling` | brankas | hook carrying thief's cur | refused | refused | refused (block 35) | refused (block 1537808) |
| `S16Salin` | brankas | copy the struct, then Inc | refused | refused | refused (block 37) | refused (block 1537809) |
| `S17Recover` | brankas | `recover()` the refusal | refused | refused | refused (block 39) | refused (block 1537810) |
| `S18Sub` | brankas | `cur.Sub("brankas")` | refused | refused | refused (block 41) | refused (block 1537811) |
| `R1` | brankas | MsgRun → `Kunci().Inc(0, cur)` | refused | n/a (MsgRun) | refused (block 43) | n/a (MsgRun not allowed: `run_submitters`) |
| `R2` | brankas | MsgRun → `Polos().Inc()` | works | n/a (MsgRun) | works (block 45) | n/a (MsgRun not allowed: `run_submitters`) |
| `R3` | brankas | MsgRun → `Peta().Set(0, cur, …)` | refused | n/a (MsgRun) | refused (block 47) | n/a (MsgRun not allowed: `run_submitters`) |
| `R4` | brankas | MsgRun → `Buku().Set(…)` | works | n/a (MsgRun) | works (block 49) | n/a (MsgRun not allowed: `run_submitters`) |
| `S08CurBasi` | ceroboh | reuse a returned (stale) cur | refused | refused | refused (block 51) | refused (block 1537814) |
| `S14HookDapatCur` | ceroboh | victim hands its cur to a hook | works (delegation) | works | works (block 53) | works (block 1537815) |
| `S15GantiImplisit` | ceroboh | re-create design A via exported non-crossing fn | works | works | works (block 55) | works (block 1537816) |
| `S21GantiKunci` | ceroboh | re-create Gembok via exported non-crossing fn | works (known limit) | works | works (block 57) | works (block 1537817) |
| `L1` | brankas | legit `Tambah` after everything | works | works | works (block 59) | works (block 1537818) |
| `L2` | ceroboh | legit `Tambah` after the takeover | refused (owner locked out) | refused | refused (block 61) | refused (block 1537819) |
| `D1` | — | deploy a pun `(*Tamper)(p)` to an attacker type | refused | refused | refused (block 63) | refused by gpas: "does not compile" (addpkg tx itself OK, block 1537820) |
| `D2` | — | deploy `ceroboh.Kunci = …` from another realm | refused | refused | refused (block 65) | refused by gpas: "does not compile" (addpkg tx itself OK, block 1537821) |

Mismatches vs expected: none
