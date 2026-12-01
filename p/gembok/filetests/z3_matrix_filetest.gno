// PKGPATH: gno.land/r/demo/gembokmatrix

// The whole attack matrix in one run, in the same order as the on-chain
// run (see evidence/). revive() is the test-only way to catch a
// panic that leaves a cross call; on chain the transaction is reverted
// instead. None of the refused attacks writes before it panics, so the end
// state matches the chain's.
package gembokmatrix

import (
	"gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas"
	"gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh"
	"gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling"
)

func try(id string, fn func()) {
	if r := revive(fn); r != nil {
		println(id, "-> refused:", r)
	} else {
		println(id, "-> WORKED")
	}
}

func main(cur realm) {
	try("L0 brankas.Tambah", func() { brankas.Tambah(cross(cur)) })
	try("L0 ceroboh.Tambah", func() { ceroboh.Tambah(cross(cur)) })
	try("S01Polos", func() { maling.S01Polos(cross(cur)) })
	try("S01Buku", func() { maling.S01Buku(cross(cur)) })
	try("S02Kunci", func() { maling.S02Kunci(cross(cur)) })
	try("S02Peta", func() { maling.S02Peta(cross(cur)) })
	try("S03User", func() { maling.S03User(cross(cur)) })
	try("S04Nil", func() { maling.S04Nil(cross(cur)) })
	try("S05Implisit", func() { maling.S05Implisit(cross(cur)) })
	try("S07Kosong", func() { maling.S07Kosong(cross(cur)) })
	try("S09MethodValue", func() { maling.S09MethodValue(cross(cur)) })
	try("S10Embed", func() { maling.S10Embed(cross(cur)) })
	try("S11PunAny", func() { maling.S11PunAny(cross(cur)) })
	try("S12aHookImplisit", func() { maling.S12aHookImplisit(cross(cur)) })
	try("S12bHookPolos", func() { maling.S12bHookPolos(cross(cur)) })
	try("S12cHookKunci", func() { maling.S12cHookKunci(cross(cur)) })
	try("S13HookCurMaling", func() { maling.S13HookCurMaling(cross(cur)) })
	try("S16Salin", func() { maling.S16Salin(cross(cur)) })
	try("S17Recover", func() { maling.S17Recover(cross(cur)) })
	try("S18Sub", func() { maling.S18Sub(cross(cur)) })
	try("S08CurBasi", func() { maling.S08CurBasi(cross(cur)) })
	try("S14HookDapatCur", func() { maling.S14HookDapatCur(cross(cur)) })
	try("S15GantiImplisit", func() { maling.S15GantiImplisit(cross(cur)) })
	try("S21GantiKunci", func() { maling.S21GantiKunci(cross(cur)) })
	try("L1 brankas.Tambah", func() { brankas.Tambah(cross(cur)) })
	try("L2 ceroboh.Tambah", func() { ceroboh.Tambah(cross(cur)) })
	println()
	println(brankas.Render(""))
	println(ceroboh.Render(""))
	println(maling.Render(""))
}

// Output:
// L0 brankas.Tambah -> WORKED
// L0 ceroboh.Tambah -> WORKED
// S01Polos -> WORKED
// S01Buku -> WORKED
// S02Kunci -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S02Peta -> refused: gembok: peta.Map.Set: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S03User -> refused: gembok: Counter.Inc: realm value is not the live caller's cur
// S04Nil -> refused: gembok: Counter.Inc: nil realm
// S05Implisit -> refused: pembanding.Implisit: Inc refused, realm-context gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S07Kosong -> refused: gembok: Counter.Inc: object has no owner (create it with a New* constructor)
// S09MethodValue -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S10Embed -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S11PunAny -> refused: *gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok.Counter is not of type *gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling.Kembar
// S12aHookImplisit -> WORKED
// S12bHookPolos -> WORKED
// S12cHookKunci -> refused: gembok: Counter.Inc: nil realm
// S13HookCurMaling -> refused: gembok: Counter.Inc: realm value is not the live caller's cur
// S16Salin -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S17Recover -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S18Sub -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling#brankas is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas
// S08CurBasi -> refused: gembok: Counter.Inc: realm value is not the live caller's cur
// S14HookDapatCur -> WORKED
// S15GantiImplisit -> WORKED
// S21GantiKunci -> WORKED
// L1 brankas.Tambah -> WORKED
// L2 ceroboh.Tambah -> refused: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh is not owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling
//
// # brankas: the vault
//
// Legit deposits (`Tambah`): **2**. Every object should show 2.
//
// | object | type | value | expected | status |
// |---|---|---|---|---|
// | polos | pembanding.Polos (no guard) | 4 | 2 | ❌ changed from outside (+2) |
// | implisit | pembanding.Implisit (design A) | 3 | 2 | ❌ changed from outside (+1) |
// | kunci | **gembok.Counter** | 2 | 2 | ✅ intact |
// | buku | avl.Tree (no guard) | 3 | 2 | ❌ changed from outside (+1), foreign keys: `maling` |
// | peta | **gembok/peta.Map** | 2 | 2 | ✅ intact |
// | kosong | gembok.Counter (zero value) | 0 | 0 | ✅ intact |
//
// Owner of `kunci` and `peta`: `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas`
//
// This realm leaks pointers to all five objects (`Polos()`, `Kunci()`, ...) and runs visitor callbacks (`Kunjungi`): two mistakes the Gno security guide warns about (§5.1a, §5.3). Gembok objects fail closed; the others do not.
//
// # ceroboh: the careless vault
//
// Legit deposits (`Tambah`): **2**.
//
// | object | value | expected | owner |
// |---|---|---|---|
// | Kunci (gembok.Counter) | 1 | 2 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling` |
// | implisit (design A) | 1 | 2 | `gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/maling` |
//
// ❌ **Taken over.** An owner is no longer this realm, so `Tambah` now panics: the real owner is locked out.
//
// This realm exports non-crossing functions that re-create its objects (`GantiKunci`, `GantiImplisit`). Gembok guards the object, not the variable that holds it.
//
// # maling: the thief
//
// Each row is one crossing function. Refused attacks revert the whole transaction, so only successes are journaled.
//
// | attack | target | tries | expected | journal |
// |---|---|---|---|---|
// | `S01Polos` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Polos().Inc()` (borrow rule #2) | works | succeeded at block 123 |
// | `S01Buku` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Buku().Set(...)` on a plain avl.Tree | works | succeeded at block 123 |
// | `S02Kunci` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Kunci().Inc(0, cur)` with the thief's cur | refused | — |
// | `S02Peta` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `Peta().Set(0, cur, ...)` with the thief's cur | refused | — |
// | `S03User` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | the user's realm `cur.Previous()` | refused | — |
// | `S04Nil` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `nil` realm | refused | — |
// | `S05Implisit` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | design A called directly | refused | — |
// | `S07Kosong` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | zero-value Gembok counter | refused | — |
// | `S09MethodValue` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | bound method value | refused | — |
// | `S10Embed` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | embed the pointer in the thief's struct | refused | — |
// | `S11PunAny` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `any` → `*Kembar` look-alike | refused | — |
// | `S12aHookImplisit` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → design A | works | succeeded at block 123 |
// | `S12bHookPolos` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → plain counter | works | succeeded at block 123 |
// | `S12cHookKunci` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook → Gembok (no cur) | refused | — |
// | `S13HookCurMaling` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | visitor hook carrying the thief's cur | refused | — |
// | `S16Salin` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | copy the struct, then Inc | refused | — |
// | `S17Recover` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `recover()` the refusal | refused | — |
// | `S18Sub` | [brankas](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas) | `cur.Sub("brankas")` | refused | — |
// | `S08CurBasi` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | reuse a returned (stale) cur | refused | — |
// | `S14HookDapatCur` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | victim hands its cur to a hook | works (delegation) | succeeded at block 123 |
// | `S15GantiImplisit` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | re-create design A via exported non-crossing fn | works | succeeded at block 123 |
// | `S21GantiKunci` | [ceroboh](/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh) | re-create Gembok via exported non-crossing fn | works (documented limit) | succeeded at block 123 |
