# ceroboh: the careless vault

Legit deposits (`Tambah`): **1**.

| object | value | expected | owner |
|---|---|---|---|
| Kunci (gembok.Counter) | 1 | 1 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling` |
| implisit (design A) | 1 | 1 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling` |

❌ **Taken over.** An owner is no longer this realm, so `Tambah` now panics: the real owner is locked out.

This realm exports non-crossing functions that re-create its objects (`GantiKunci`, `GantiImplisit`). Gembok guards the object, not the variable that holds it.

