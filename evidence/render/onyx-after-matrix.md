# brankas: the vault

Legit deposits (`Tambah`): **2**. Every object should show 2.

| object | type | value | expected | status |
|---|---|---|---|---|
| polos | pembanding.Polos (no guard) | 4 | 2 | ❌ changed from outside (+2) |
| implisit | pembanding.Implisit (design A) | 3 | 2 | ❌ changed from outside (+1) |
| kunci | **gembok.Counter** | 2 | 2 | ✅ intact |
| buku | avl.Tree (no guard) | 3 | 2 | ❌ changed from outside (+1), foreign keys: `maling` |
| peta | **gembok/peta.Map** | 2 | 2 | ✅ intact |
| kosong | gembok.Counter (zero value) | 0 | 0 | ✅ intact |

Owner of `kunci` and `peta`: `gno.land/r/<A>/brankas`

This realm leaks pointers to all five objects (`Polos()`, `Kunci()`, ...) and runs visitor callbacks (`Kunjungi`): two mistakes the Gno security guide warns about (§5.1a, §5.3). Gembok objects fail closed; the others do not.

# ceroboh: the careless vault

Legit deposits (`Tambah`): **1**.

| object | value | expected | owner |
|---|---|---|---|
| Kunci (gembok.Counter) | 1 | 1 | `gno.land/r/<A>/maling` |
| implisit (design A) | 1 | 1 | `gno.land/r/<A>/maling` |

❌ **Taken over.** An owner is no longer this realm, so `Tambah` now panics: the real owner is locked out.

This realm exports non-crossing functions that re-create its objects (`GantiKunci`, `GantiImplisit`). Gembok guards the object, not the variable that holds it.

