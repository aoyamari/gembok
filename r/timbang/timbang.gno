// Package timbang ("scales") measures what a Gembok guard costs. Local only,
// not deployed. Each XxxN(n) mutates one object n times in one transaction;
// gas(n=11) - gas(n=1) over 10 gives the per-mutation cost without the fixed
// cost of a transaction.
package timbang

import (
	"gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok"
	"gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok/peta"
	"gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/pembanding"
	"gno.land/p/nt/avl/v0"
)

var (
	polos     *pembanding.Polos
	implisit  *pembanding.Implisit
	kunci     *gembok.Counter
	buku      *avl.Tree
	petaKunci *peta.Map
)

func init(cur realm) {
	polos = &pembanding.Polos{}
	implisit = pembanding.NewImplisit()
	kunci = gembok.NewCounter(0, cur)
	buku = avl.NewTree()
	petaKunci = peta.New(0, cur)
	buku.Set("k", 0)
	petaKunci.Set(0, cur, "k", 0)
}

func Noop(cur realm, n int) {
	for i := 0; i < n; i++ {
	}
}

func PolosN(cur realm, n int) {
	for i := 0; i < n; i++ {
		polos.Inc()
	}
}

func ImplisitN(cur realm, n int) {
	for i := 0; i < n; i++ {
		implisit.Inc()
	}
}

func KunciN(cur realm, n int) {
	for i := 0; i < n; i++ {
		kunci.Inc(0, cur)
	}
}

func BukuN(cur realm, n int) {
	for i := 0; i < n; i++ {
		buku.Set("k", i)
	}
}

func PetaN(cur realm, n int) {
	for i := 0; i < n; i++ {
		petaKunci.Set(0, cur, "k", i)
	}
}

func Render(_ string) string { return "timbang: gas bench, see README" }
