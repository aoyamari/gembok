# brankas: the vault

Legit deposits (`Tambah`): **2**. Every object should show 2.

| object | type | value | expected | status |
|---|---|---|---|---|
| polos | pembanding.Polos (no guard) | 5 | 2 | ❌ changed from outside (+3) |
| implisit | pembanding.Implisit (design A) | 3 | 2 | ❌ changed from outside (+1) |
| kunci | **gembok.Counter** | 2 | 2 | ✅ intact |
| buku | avl.Tree (no guard) | 4 | 2 | ❌ changed from outside (+2), foreign keys: `maling` `run` |
| peta | **gembok/peta.Map** | 2 | 2 | ✅ intact |
| kosong | gembok.Counter (zero value) | 0 | 0 | ✅ intact |

Owner of `kunci` and `peta`: `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas`

This realm leaks pointers to all five objects (`Polos()`, `Kunci()`, ...) and runs visitor callbacks (`Kunjungi`): two mistakes the Gno security guide warns about (§5.1a, §5.3). Gembok objects fail closed; the others do not.

