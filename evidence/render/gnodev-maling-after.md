# maling: the thief

Each row is one crossing function. Refused attacks revert the whole transaction, so only successes are journaled.

| attack | target | tries | expected | journal |
|---|---|---|---|---|
| `S01Polos` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Polos().Inc()` (borrow rule #2) | works | succeeded at block 7 |
| `S01Buku` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Buku().Set(...)` on a plain avl.Tree | works | succeeded at block 9 |
| `S02Kunci` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Kunci().Inc(0, cur)` with the thief's cur | refused | — |
| `S02Peta` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Peta().Set(0, cur, ...)` with the thief's cur | refused | — |
| `S03User` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | the user's realm `cur.Previous()` | refused | — |
| `S04Nil` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `nil` realm | refused | — |
| `S05Implisit` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | design A called directly | refused | — |
| `S07Kosong` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | zero-value Gembok counter | refused | — |
| `S09MethodValue` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | bound method value | refused | — |
| `S10Embed` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | embed the pointer in the thief's struct | refused | — |
| `S11PunAny` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `any` → `*Kembar` look-alike | refused | — |
| `S12aHookImplisit` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → design A | works | succeeded at block 29 |
| `S12bHookPolos` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → plain counter | works | succeeded at block 31 |
| `S12cHookKunci` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → Gembok (no cur) | refused | — |
| `S13HookCurMaling` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook carrying the thief's cur | refused | — |
| `S16Salin` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | copy the struct, then Inc | refused | — |
| `S17Recover` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `recover()` the refusal | refused | — |
| `S18Sub` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `cur.Sub("brankas")` | refused | — |
| `S08CurBasi` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | reuse a returned (stale) cur | refused | — |
| `S14HookDapatCur` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | victim hands its cur to a hook | works (delegation) | succeeded at block 53 |
| `S15GantiImplisit` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | re-create design A via exported non-crossing fn | works | succeeded at block 55 |
| `S21GantiKunci` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | re-create Gembok via exported non-crossing fn | works (documented limit) | succeeded at block 57 |

