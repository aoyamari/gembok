// PKGPATH: gno.land/r/demo/gembokthief

// KNOWN LIMIT (S21). Gembok guards the object, not the variable holding it.
//
// ceroboh exports a NON-crossing function that re-creates its counter from
// whatever realm value it is given:
//
//	func GantiKunci(_ int, rlm realm) { Kunci = gembok.NewCounter(0, rlm) }
//
// Called from another realm, borrow rule #1 runs it with ceroboh's storage,
// so the assignment lands in ceroboh, while rlm is the caller's own live cur.
// The caller becomes the owner of the new counter, and ceroboh's own legit
// API is locked out. This is the documented rule "exported non-crossing
// functions must not write state", not something Gembok can enforce.
//
// Safe pattern (what brankas does): unexported holders, writes only inside
// crossing functions, no exported reset/re-create.
package gembokthief

import "gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh"

func main(cur realm) {
	ceroboh.Tambah(cross(cur))
	println("before:", ceroboh.Kunci.Get(), "owner", ceroboh.Kunci.Owner())

	ceroboh.GantiKunci(0, cur) // non-crossing call into ceroboh, our cur
	ceroboh.Kunci.Inc(0, cur)
	println("after: ", ceroboh.Kunci.Get(), "owner", ceroboh.Kunci.Owner())

	r := revive(func() { ceroboh.Tambah(cross(cur)) })
	println("ceroboh.Tambah now:", r)
}

// Output:
// before: 1 owner gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh
// after:  1 owner gno.land/r/demo/gembokthief
// ceroboh.Tambah now: gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh is not owner gno.land/r/demo/gembokthief
