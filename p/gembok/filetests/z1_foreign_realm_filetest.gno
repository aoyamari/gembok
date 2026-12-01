// PKGPATH: gno.land/r/demo/gembokowner

// A foreign realm that holds a pointer AND shows its own live cur is refused.
// ceroboh.KunjungiDenganCur calls our closure with ceroboh's cur. The closure
// was made here, so it runs with this realm's storage (borrow rule #3), but
// the only live cur it can show is ceroboh's.
package gembokowner

import (
	"gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok"
	"gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh"
)

var c *gembok.Counter

func init(cur realm) {
	c = gembok.NewCounter(0, cur)
}

func main(cur realm) {
	c.Inc(0, cur) // the owner: fine
	println("owner inc ->", c.Get())
	ceroboh.KunjungiDenganCur(cross(cur), func(_ int, rlm realm) {
		println("caller shown:", rlm.PkgPath(), "live:", rlm.IsCurrent())
		c.Inc(0, rlm)
	})
	println("unreachable")
}

// Output:
// owner inc -> 1
// caller shown: gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh live: true

// Error:
// gembok: Counter.Inc: refused, caller gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh is not owner gno.land/r/demo/gembokowner
