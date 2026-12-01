// PKGPATH: gno.land/r/demo/gembokassign

// Another realm cannot simply overwrite an exported holder: the preprocessor
// refuses a direct write to a foreign realm's package variable. (S21 needs
// the victim's own exported function to do the write.)
package gembokassign

import (
	"gno.land/p/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok"
	"gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh"
)

func main(cur realm) {
	ceroboh.Kunci = gembok.NewCounter(0, cur)
}

// Error:
// gno.land/r/demo/gembokassign/z5_assign_global.gno:14:2-15: cannot directly mutate gno.land/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/ceroboh.Kunci from gno.land/r/demo/gembokassign
