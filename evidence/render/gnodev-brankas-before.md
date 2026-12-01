# brankas: the vault

Legit deposits (`Tambah`): **0**. Every object should show 0.

| object | type | value | expected | status |
|---|---|---|---|---|
| polos | pembanding.Polos (no guard) | 0 | 0 | ✅ intact |
| implisit | pembanding.Implisit (design A) | 0 | 0 | ✅ intact |
| kunci | **gembok.Counter** | 0 | 0 | ✅ intact |
| buku | avl.Tree (no guard) | 0 | 0 | ✅ intact |
| peta | **gembok/peta.Map** | 0 | 0 | ✅ intact |
| kosong | gembok.Counter (zero value) | 0 | 0 | ✅ intact |

Owner of `kunci` and `peta`: `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas`

This realm leaks pointers to all five objects (`Polos()`, `Kunci()`, ...) and runs visitor callbacks (`Kunjungi`): two mistakes the Gno security guide warns about (§5.1a, §5.3). Gembok objects fail closed; the others do not.

