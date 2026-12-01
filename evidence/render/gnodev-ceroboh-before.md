# ceroboh: the careless vault

Legit deposits (`Tambah`): **0**.

| object | value | expected | owner |
|---|---|---|---|
| Kunci (gembok.Counter) | 0 | 0 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh` |
| implisit (design A) | 0 | 0 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh` |

✅ Both objects are still owned by this realm.

This realm exports non-crossing functions that re-create its objects (`GantiKunci`, `GantiImplisit`). Gembok guards the object, not the variable that holds it.

