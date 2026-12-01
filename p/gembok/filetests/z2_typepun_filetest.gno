// PKGPATH: gno.land/r/demo/gembokpun

// launderattack.Convert-style pun: convert a *gembok.Counter to a type the
// attacker controls. Counter's fields are unexported,
// so no foreign type has an identical underlying type. Refused before
// anything runs (at preprocess, so also at addpkg).
package gembokpun

import "gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok"

type Tamper struct {
	lock gembok.Lock
	n    int
}

func Convert(p *gembok.Counter) *Tamper { return (*Tamper)(p) }

func main(cur realm) {
	t := Convert(gembok.NewCounter(0, cur))
	t.n = 999
}

// Error:
// gno.land/r/demo/gembokpun/z2_typepun.gno:16:50-62: cannot convert p<VPBlock(1,0)> (of type *gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok.Counter) to type *gno.land/r/demo/gembokpun.Tamper
