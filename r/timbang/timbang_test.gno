package timbang

import "testing"

// Run with: gno test -v ./r/timbang  (each test prints --- GAS)

func TestNoop_1(cur realm, t *testing.T) { Noop(cross(cur), 1) }

func TestNoop_11(cur realm, t *testing.T) { Noop(cross(cur), 11) }

func TestPolosN_1(cur realm, t *testing.T) { PolosN(cross(cur), 1) }

func TestPolosN_11(cur realm, t *testing.T) { PolosN(cross(cur), 11) }

func TestImplisitN_1(cur realm, t *testing.T) { ImplisitN(cross(cur), 1) }

func TestImplisitN_11(cur realm, t *testing.T) { ImplisitN(cross(cur), 11) }

func TestKunciN_1(cur realm, t *testing.T) { KunciN(cross(cur), 1) }

func TestKunciN_11(cur realm, t *testing.T) { KunciN(cross(cur), 11) }

func TestBukuN_1(cur realm, t *testing.T) { BukuN(cross(cur), 1) }

func TestBukuN_11(cur realm, t *testing.T) { BukuN(cross(cur), 11) }

func TestPetaN_1(cur realm, t *testing.T) { PetaN(cross(cur), 1) }

func TestPetaN_11(cur realm, t *testing.T) { PetaN(cross(cur), 11) }
