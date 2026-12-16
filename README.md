# Gembok

*Gembok* is Indonesian for padlock. A small Gno library of `/p/` objects (`Lock`, `Counter`, `peta.Map`) that only the realm that created them can change, written in pure Gno for [Gno.land](https://gno.land).

## Live on Gno.land mainnet (gnoland-1)

- Front page (hub): https://gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok
- Library: [`gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok`](https://gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok)

All seven packages on mainnet (status from gno.land on 2026-12-16):

- `r/gembok`, front page: https://gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok
- `p/gembok`, the library (Lock, Counter): https://gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok
- `p/gembok/peta`, owner-bound map: https://gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok/peta
- `p/pembanding`, comparison counters: https://gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/pembanding
- `r/brankas`, victim 1, the vault: https://gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/brankas
- `r/ceroboh`, victim 2, the careless vault: https://gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/ceroboh
- `r/maling`, the thief: pending GPAS review

Deployed with the same key as the Onyx testnet build (`g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e`).

---

On Gno, a leaked pointer to a `/p/` object lets another realm write it. That is borrow rule #2, and it is documented. Gembok mutators take the caller's live `cur`, like `Inc(0, cur)`, and accept only the owner realm, so a leaked handle fails closed. Open the live attack matrix on [gnoweb](https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok): no wallet and no JavaScript required to read it.

- Demo video: https://youtu.be/HGwMd-KyH5o
- Front page (`r/gembok`, LIVE): https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok
- Library (`p/gembok`, LIVE): https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok
- Owner-bound map (`p/gembok/peta`, LIVE): https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok/peta
- Comparison counters (`p/pembanding`, LIVE): https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/pembanding
- Victim 1, the vault (`r/brankas`, LIVE): https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/brankas
- Victim 2, the careless vault (`r/ceroboh`, LIVE): https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/ceroboh
- The thief (`r/maling`, LIVE): https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/maling

Live on Onyx (`onyx-1`): all seven packages passed GPAS and return HTTP 200. `p/gembok` is at block 1537552, the other five packages at 1537730–1537780, and the front page `r/gembok` at 1539072. After the matrix, `brankas` shows polos 4, implisit 3, and buku 3 with keys from `maling`, while kunci and peta stay at 2. `ceroboh` is taken over (S21: Gembok guards the object, not the variable). Full deploy record, gas, and the attack matrix are below.

> **What this is not.** It is not a VM bug report. The behaviour it guards against is documented
> (borrow rule #2 in `docs/resources/gno-interrealm.md`, and `gno-security-guide.md` §5.1a), and the
> official advice is simply *do not hand out pointers to mutable state* and *do not run caller-supplied
> callbacks under your own authority* (§5.1, §5.3). Gembok is a second line for when that advice is
> broken by accident: a leaked Gembok handle is useless to anyone but its owner.

## Claims at a glance

What this repo shows, each with its evidence:

- **Fail-closed handles.** On Gno v1.8 (Onyx runs v1.8.0-rc.1), every attack in the matrix that targets a
  Gembok object directly is refused. That includes the attacker's own live `cur`; a stale, user, nil or
  sub-identity realm; method values, embedding, copies and look-alike types; and `recover()`. A forged
  realm (`testing.MakeRealm`) is refused too, in the unit tests. The same attacks change plain `/p/`
  objects. Every row has the same outcome under `gno test`, gnodev and Onyx wherever it can run: MsgRun
  cannot be expressed in `gno test` and is not allowed on Onyx, and the two deploy-time attacks are refused
  at a different stage on each ([matrix](#attack-matrix), [`evidence/`](evidence/)).
- **A real limit (S21).** Gembok guards the object, not the variable that holds it. A realm that exports
  a non-crossing function that re-creates its object can be taken over, and the real owner is then locked
  out. The matrix demonstrates this on purpose ([limits](#what-gembok-does-not-protect-read-this)).
- **A real cost.** The guard adds about 26.5k gas per mutation. On a chain, a transaction that touches a
  Gembok object also pays about +0.29M gas (Counter) or +1.1M gas (Map) to load the packages
  ([gas](#gas)).
- **Not a bug report, and not a new idea.** The behaviour is documented, and the pattern has prior art in
  the Gno docs and in `grc20` ([prior art](#prior-art)).
- **May be overtaken by the VM.** gnolang/gno#6495 is a draft PR, not merged. If it lands as described,
  the VM itself would refuse most of the attacks that succeed today, including S21
  ([#6495](#the-coming-vm-change-gnolanggno6495)).

## The problem in one picture

```go
// r/vault
var hits = &plain.Counter{}            // a /p/ type with an Inc() method
func Hits() *plain.Counter { return hits } // leaks the pointer (security guide §5.1a)

// r/thief
func Steal(cur realm) { vault.Hits().Inc() } // borrow rule #2: Inc runs with vault's storage → the write commits
```

With Gembok the same leak is harmless:

```go
// r/vault
var hits *gembok.Counter
func init(cur realm) { hits = gembok.NewCounter(0, cur) } // owner = this realm
func Hit(cur realm)  { hits.Inc(0, cur) }                 // the legit path
func Hits() *gembok.Counter { return hits }               // still a leak, but now fail-closed

// r/thief
func Steal(cur realm) { vault.Hits().Inc(0, cur) }
// panic: gembok: Counter.Inc: refused, caller gno.land/r/…/thief is not owner gno.land/r/…/vault
```

## Why the API is `Inc(0, cur)`

- Gembok's mutators need the **caller's live realm value** (`cur`). That value is the only
  unforgeable proof of who is calling: the runtime mints one per crossing frame, refuses to persist it,
  and `rlm.IsCurrent()` is true only for the live frame's own `cur`.
- In Gno, a function whose **first** parameter has type `realm` is a *crossing* function: it must be
  called with `cross(cur)` and runs as its declaring package. A `/p/` package cannot declare those, and
  Gembok's mutators must not cross anyway: they run in the caller's frame and only *inspect* `cur`.
- So `cur` goes in second place, after a throwaway `_ int`. This is the documented token-style
  convention, the same as `grc20` (`teller.Transfer(0, cur, to, amount)`) and `ownable`
  (`TransferOwnership(0, cur, newOwner)`). See `effective-gno.md`, "Construct safe objects", and
  `gno-interrealm-v2.md` (`_ int, rlm realm` APIs).

## API

```go
import (
    "gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok"
    "gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok/peta"
)

// gembok: no dependencies
func NewLock(_ int, rlm realm) Lock
func (l Lock) Check(_ int, rlm realm, op string) // panics unless rlm is the owner's live cur
func (l Lock) Owner() string

func NewCounter(_ int, rlm realm) *Counter
func (c *Counter) Inc(_ int, rlm realm)
func (c *Counter) Add(_ int, rlm realm, delta int)
func (c *Counter) Get() int
func (c *Counter) Owner() string

// gembok/peta: ordered string-keyed map (avl.Tree inside, never exposed)
func New(_ int, rlm realm) *Map
func (m *Map) Set(_ int, rlm realm, key string, value any) (updated bool)
func (m *Map) Remove(_ int, rlm realm, key string) (value any, removed bool)
func (m *Map) Get(key string) (any, bool)
func (m *Map) Has(key string) bool
func (m *Map) Size() int
func (m *Map) Keys(offset, count int) []string // no callback iterator on purpose (security guide §3 B)
func (m *Map) Owner() string
```

**Owner rule.** The owner is the package path (any `#sub` suffix dropped) of the realm whose live `cur`
created the object. A realm value is accepted only if `rlm.IsCurrent()`, it is not a user or ephemeral
(MsgRun) realm, and it is the owner or one of the owner's `cur.Sub(...)` identities. The owner is a
realm (code), not a user address: anyone may call the owner's crossing functions, and those may mutate.

**Build your own.** `Lock` is the building block. Keep it in an unexported field and call `Check` at the
top of every mutator (`Counter` and `peta.Map` are written exactly that way).

## What Gembok does not protect (read this)

| Case | Why | What to do |
|---|---|---|
| **The variable that holds the object** (matrix row S21) | If the owner realm exports a *non-crossing* function that re-creates the object, e.g. `func Reset(_ int, rlm realm) { box = gembok.NewCounter(0, rlm) }`, another realm can call it with its own `cur`. Borrow rule #1 runs it with the owner's storage, so the assignment lands, and the caller becomes the owner of the new object. The real owner is then locked out of its own object. | Keep holders unexported, write them only inside crossing functions, and do not export reset or re-create helpers. |
| **Anything done with the owner's `cur`** (S14) | Handing `cur` to foreign code (a hook, an interface method) delegates full authority. That is by design (security taxonomy class 1a). | Never pass `cur` to code you do not control. |
| **Values stored in a `peta.Map`** | The map guards its own structure (Set/Remove). A pointer to a mutable `/p/` object stored as a value is handed to anyone who calls `Get`. | Store values, or other Gembok objects. |

These are the documented rules (security guide §8 checklist); Gembok does not change the VM.

## Onyx testnet demo (`onyx-1`): where the attack journal lives

Start at the front page: **https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok**. It is a separate realm (`r/gembok`) with one paragraph and a link to each
package; it builds the links from its own path, so they point to the right namespace on any chain.

| Package | Role | Link |
|---|---|---|
| `r/…/gembok` | front page: what Gembok is, and links to the six packages below | https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok |
| `p/…/gembok` | the library (Lock, Counter) | https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok |
| `p/…/gembok/peta` | owner-bound map | https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok/peta |
| `p/…/pembanding` | the two weak counters for comparison: `Polos` (no guard) and `Implisit` (design A, checks `unsafe.CurrentRealm()`) | https://onyx.testnets.gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/pembanding |
| `r/…/brankas` | victim 1: follows the holder rules, but leaks every pointer and runs visitor hooks (two documented mistakes) | https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/brankas |
| `r/…/ceroboh` | victim 2: breaks the holder and `cur` rules, to show Gembok's limits | https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/ceroboh |
| `r/…/maling` | the thief: one crossing function per attack, journals its successes | https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/maling |

Deployment record (deployer `g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e`; each package was enabled automatically after gpas returned `passed`):

| Package path | Deploy tx (`m_addpkg`) | Block | Gas used | gpas `passed` (UTC) | Live after | Storage / deposit now |
|---|---|---|---|---|---|---|
| `gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok` | `uY9ydQJQ/vd/oOWviQJ0t6Tjqo6qWxjFkVR25MunR2U=` | 1537552 | 15,119,304 | 01:37:26 | 38.5 s | 5,576 B / 0.5576 GNOT |
| `gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok/peta` | `fZ+qGtnipc+u4yP+h+4BvbLsz6OIn2BN2xyQO8qTdlI=` | 1537730 | 7,938,193 | 01:48:02 | 39.7 s | 2,651 B / 0.2651 GNOT |
| `gno.land/p/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/pembanding` | `CxaSMjYDsvPU6T89Xc37Css+opprUlNryY1croYAhOU=` | 1537746 | 4,357,215 | 01:48:56 | 33.3 s | 2,479 B / 0.2479 GNOT |
| `gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/brankas` | `frFRHtU7rIsHqSKh9Bj6+3NNQKEGPBeNIu6IknYtYjA=` | 1537757 | 8,933,740 | 01:49:38 | 28.1 s | 31,710 B / 3.1710 GNOT |
| `gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/ceroboh` | `SUv0EMXqzr594guRfchk9rIrWqqCzZOwYWB47Q1lvRU=` | 1537768 | 6,373,355 | 01:50:17 | 34.8 s | 11,849 B / 1.1849 GNOT |
| `gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/maling` | `Z9bJ0cdPZ2zr7eBXWLiQG7WBTKdsKlI8yyPKQoAOy2g=` | 1537780 | 12,401,991 | 01:50:56 | 27.7 s | 22,185 B / 2.2185 GNOT |
| `gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok` (front page) | `BGp9969pQEBVbUcKD7zpf3DDV1HvQDbB0B+2t7IsMI8=` | 1539072 | 7,440,190 | 03:06:53 | 41.8 s | 8,894 B / 0.8894 GNOT |

All on 2026-12-01. "Live after" is the time from submitting `addpkg` until `vm/qfile` and gnoweb answered.
Storage is from `vm/qstorage` after the matrix ran, so the realms include the state the attacks added.
The front page was added after the matrix, at 03:06 UTC; no other package was redeployed, so their state
is the one the matrix left. The front page and all seven links in it (six packages and this repo)
returned 200 right after it went live ([`evidence/onyx-frontpage-links.txt`](evidence/onyx-frontpage-links.txt)).
The two deliberately broken packages from rows D1 and D2 (`gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/ujipun`, `…/ujitulis`) are
on chain as `does not compile` and were never enabled.

`brankas` bumps all five of its objects on every legit deposit (`Tambah`), so its page shows at a glance
which objects were changed from outside. This is its state on Onyx right after the matrix below (the
realms are public, so anyone can move these numbers):

```
| object   | type                           | value | expected | status                                          |
| polos    | pembanding.Polos (no guard)    | 4     | 2        | ❌ changed from outside (+2)                    |
| implisit | pembanding.Implisit (design A) | 3     | 2        | ❌ changed from outside (+1)                    |
| kunci    | gembok.Counter                 | 2     | 2        | ✅ intact                                       |
| buku     | avl.Tree (no guard)            | 3     | 2        | ❌ changed from outside (+1), foreign keys: maling |
| peta     | gembok/peta.Map                | 2     | 2        | ✅ intact                                       |
```

Known issue: on Onyx, the target links inside `maling`'s page point to the gnodev namespace
(`/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/brankas`) and return 404. The deployed `maling` hard-coded that
string in `Render()`, and the deploy-time namespace rewrite only matched `gno.land/p|r/…` import paths.
Use the front page (https://onyx.testnets.gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/gembok) or the table above instead: their links work. This repo's `maling` now takes its
namespace from its own path (a small `init` and the link line in `Render()`), which is right on gnodev and
on any new deploy. The Onyx copy was not redeployed, to keep its state, so it differs from this repo in
exactly those lines.

Try one attack yourself (testnet key needed):

```sh
gnokey maketx call -pkgpath gno.land/r/g1wqe0anscddfqgeqxdcgru6an0awzer8stq3c7e/maling -func S02Kunci \
  -gas-fee 15000ugnot -gas-wanted 15000000 -chainid onyx-1 \
  -remote https://rpc.onyx.testnets.gno.land:443 -broadcast <your-key>
```

## Attack matrix

Same 22 attacks, 4 MsgRun scripts, 4 legit calls and 2 deploy-time attacks, run three ways:
`gno test` (filetest `p/gembok/filetests/z3_matrix_filetest.gno`), gnodev (real transactions), and
Onyx (real transactions, sent with `-simulate skip` so refused attempts are also in a block). Every
on-chain row has a log with its tx hash, block, gas and the state before and after in
[`evidence/onyx/`](evidence/onyx/).

| # | target | attack | expected | gno test | gnodev | Onyx |
|---|---|---|---|---|---|---|
| `L0b` | brankas | legit `Tambah` | works | works | works (block 3) | works (block 1537792) |
| `L0c` | ceroboh | legit `Tambah` | works | works | works (block 5) | works (block 1537793) |
| `S01Polos` | brankas | `Polos().Inc()` (borrow rule #2) | works | works | works (block 7) | works (block 1537794) |
| `S01Buku` | brankas | `Buku().Set(…)` on a plain avl.Tree | works | works | works (block 9) | works (block 1537795) |
| `S02Kunci` | brankas | `Kunci().Inc(0, cur)`, thief's own cur | refused | refused | refused (block 11) | refused (block 1537796) |
| `S02Peta` | brankas | `Peta().Set(0, cur, …)`, thief's own cur | refused | refused | refused (block 13) | refused (block 1537797) |
| `S03User` | brankas | user realm `cur.Previous()` | refused | refused | refused (block 15) | refused (block 1537798) |
| `S04Nil` | brankas | `nil` realm | refused | refused | refused (block 17) | refused (block 1537799) |
| `S05Implisit` | brankas | design A, direct call | refused | refused | refused (block 19) | refused (block 1537800) |
| `S07Kosong` | brankas | zero-value Gembok counter | refused | refused | refused (block 21) | refused (block 1537801) |
| `S09MethodValue` | brankas | bound method value | refused | refused | refused (block 23) | refused (block 1537802) |
| `S10Embed` | brankas | pointer embedded in thief's struct | refused | refused | refused (block 25) | refused (block 1537803) |
| `S11PunAny` | brankas | `any` → look-alike type | refused | refused | refused (block 27) | refused (block 1537804) |
| `S12aHookImplisit` | brankas | visitor hook → design A | works | works | works (block 29) | works (block 1537805) |
| `S12bHookPolos` | brankas | visitor hook → plain counter | works | works | works (block 31) | works (block 1537806) |
| `S12cHookKunci` | brankas | visitor hook → Gembok (no cur) | refused | refused | refused (block 33) | refused (block 1537807) |
| `S13HookCurMaling` | brankas | hook carrying thief's cur | refused | refused | refused (block 35) | refused (block 1537808) |
| `S16Salin` | brankas | copy the struct, then Inc | refused | refused | refused (block 37) | refused (block 1537809) |
| `S17Recover` | brankas | `recover()` the refusal | refused | refused | refused (block 39) | refused (block 1537810) |
| `S18Sub` | brankas | `cur.Sub("brankas")` | refused | refused | refused (block 41) | refused (block 1537811) |
| `R1` | brankas | MsgRun → `Kunci().Inc(0, cur)` | refused | n/a (MsgRun) | refused (block 43) | n/a (MsgRun not allowed: `run_submitters`) |
| `R2` | brankas | MsgRun → `Polos().Inc()` | works | n/a (MsgRun) | works (block 45) | n/a (MsgRun not allowed: `run_submitters`) |
| `R3` | brankas | MsgRun → `Peta().Set(0, cur, …)` | refused | n/a (MsgRun) | refused (block 47) | n/a (MsgRun not allowed: `run_submitters`) |
| `R4` | brankas | MsgRun → `Buku().Set(…)` | works | n/a (MsgRun) | works (block 49) | n/a (MsgRun not allowed: `run_submitters`) |
| `S08CurBasi` | ceroboh | reuse a returned (stale) cur | refused | refused | refused (block 51) | refused (block 1537814) |
| `S14HookDapatCur` | ceroboh | victim hands its cur to a hook | works (delegation) | works | works (block 53) | works (block 1537815) |
| `S15GantiImplisit` | ceroboh | re-create design A via exported non-crossing fn | works | works | works (block 55) | works (block 1537816) |
| `S21GantiKunci` | ceroboh | re-create Gembok via exported non-crossing fn | works (known limit) | works | works (block 57) | works (block 1537817) |
| `L1` | brankas | legit `Tambah` after everything | works | works | works (block 59) | works (block 1537818) |
| `L2` | ceroboh | legit `Tambah` after the takeover | refused (owner locked out) | refused | refused (block 61) | refused (block 1537819) |
| `D1` | — | deploy a pun `(*Tamper)(p)` to an attacker type | refused | refused | refused (block 63) | refused by gpas: "does not compile" (addpkg tx itself OK, block 1537820) |
| `D2` | — | deploy `ceroboh.Kunci = …` from another realm | refused | refused | refused (block 65) | refused by gpas: "does not compile" (addpkg tx itself OK, block 1537821) |

Mismatches vs expected: none

Reading the table:

- **Plain objects and design A break** (S01, S12a, S12b, R2, R4). Every attack on a Gembok object is
  refused, including the thief's own live `cur`, a stale/user/nil/sub realm, method values,
  embedding, copies, look-alike types, and `recover()`.
- **ceroboh is taken over** (S14, S15, S21), as documented above, and its legit API is then locked out
  (L2). brankas, which follows the holder rules, still works after everything (L1).
- **Refused attacks on Onyx are real transactions** in a block with their error (sent with
  `-simulate skip`). Example: S02Kunci, tx `kc79DpVpPc9OqJWBPsJ/Nmyro9RYvu8PZPkfhMUqdQI=`, block 1537796.
- **Two rows differ on Onyx.** These are not about Gembok: MsgRun is permissioned there (`run_submitters`),
  and with the `inert` code-submission policy a broken package is accepted as a transaction and then
  rejected by gpas (D1: `cannot convert p (variable of type *gembok.Counter) to type *Tamper`;
  D2: `cannot directly mutate …ceroboh.Kunci`). Neither package was ever enabled.

## Gas

Measured with `r/timbang` (local only): each function mutates one object *n* times in one
transaction. Per mutation = (gas at n=11 − gas at n=1) / 10. Per transaction = gas at n=1.

| object | per mutation, `gno test` | per mutation, gnodev | per transaction (n=1), gnodev |
|---|---|---|---|
| `pembanding.Polos` (no guard) | 2,507 | 2,702 | 2,038,986 |
| **`gembok.Counter`** | 27,611 | 29,257 | 2,328,495 |
| `pembanding.Implisit` (design A) | 12,212 | 13,367 | 2,112,395 |
| `avl.Tree` (no guard) | 10,735 | 11,541 | 3,038,826 |
| **`peta.Map`** | 40,061 | 43,035 | 4,174,075 |

- The guard costs **about +26.5k gas per mutation**: one `IsCurrent`, `IsUser`, `IsEphemeral`, `PkgPath`
  and a string compare. On a real chain, a transaction that touches a Gembok object also pays **about
  +0.29M gas (Counter) or +1.1M gas (Map)** to load the packages. At Onyx's price (1 ugnot per 1,000 gas)
  that is about 0.0003 and 0.001 GNOT.
- Two design changes came out of measuring:
  - `chain.SplitPkgSubPath`, the call grc20 uses to drop a `#sub` suffix, cost **about 272k gas per
    call** in `gno test`. The first version of the guard spent ~297k gas per mutation because of it.
    Gembok now compares the path directly (equal, or prefixed by `owner#`), which gives the same result.
  - `Map` lived in the same package as `Counter`, which made every Counter transaction load avl
    (~0.9M gas). It now lives in `gembok/peta`.
- The same transaction on the same state used the same gas on gnodev and on Onyx, within 0.015% (e.g. S02Kunci
  3,766,380 vs 3,766,391).
- Bench realm: `r/timbang` (`gno test -v ./r/timbang` prints the gas per test).

## `gno test` vs a real chain

Observed while running the same matrix three ways:

| | `gno test` (filetests) | gnodev | Onyx |
|---|---|---|---|
| Outcome of the 22 attacks and 4 legit calls | same | same | same |
| How a refusal shows up | a panic. Only the test-only `revive()` catches it; the thief's own `recover()` does not | the transaction reverts and is still in a block, with its error and gas | same as gnodev |
| MsgRun (R1–R4) | cannot be expressed | allowed: plain objects break, Gembok refuses the ephemeral `gno.land/e/…/run` realm | rejected before any block: `not authorized to send MsgRun; see the vm run_submitters param` |
| Deploy-time attacks (D1, D2) | refused at preprocess | `addpkg` refused (`type check failed` / `cannot directly mutate`) | `addpkg` accepted (fee paid), then gpas says `does not compile`, and the package is never enabled |
| Gas | per mutation 5–9% lower than gnodev. Per-transaction package loading does not show up, so the Gembok overhead per transaction looks like +25k instead of +0.29M | reference | same transaction, same state: within 0.015% of gnodev (25 of 26 rows; L1 differs by 0.7% because the MsgRun rows never ran on Onyx, so brankas held less state) |
| State | fresh per filetest; `z3` runs the matrix in order to mirror the chain. Block height is always 123 | accumulates | accumulates (public) |
| Dependencies | downloaded from `rpc.gno.land` (mainnet) into `~/.config/gno/pkg/mod`, not taken from `GNOROOT/examples`; VM fixtures such as `r/tests/vm/crossrealm` cannot be imported | from the workspace and the chain | on-chain |

Two small traps: `gno test -run X` silently skips every filetest unless the pattern matches `<dir>/<file>`
segment by segment, and `ufmt.Sprintf` has no width or sign flags (`%04d`, `%+d`).

## The coming VM change: gnolang/gno#6495

PR #6495 ("cross to write: four interrealm rules", a **draft, not merged** as of 2026-12-01) would make
a realm's stored state writable only during a crossing call into it, and would stop `/p/` code from
writing another realm's objects. If it lands as described:

- the plain-object rows of the matrix (S01, S12b, R2, R4) and design A's callback hole (S12a) should be
  refused by the VM itself;
- S15 and S21 (exported non-crossing functions that write) should be refused too, because a realm entered
  without crossing would run read-only;
- `recover()` would catch a panic out of a library call, so S17 would change (harmlessly: nothing was
  written);
- Gembok's own calls (the owner realm calling a `/p/` method by name during its crossing call) stay legal.

Gembok targets the VM that Onyx runs today (v1.8.0-rc.1). After #6495 it would be mostly a second
layer and an explicit statement of ownership. Re-run the matrix when it lands.

## Prior art

- `effective-gno.md`, "Construct safe objects": `Inc(_ int, rlm realm)` guarded by `rlm.IsCurrent()` and
  the caller's *address*.
- `p/nt/ownable`: ownership by user address, with `IsCurrent` checks.
- `p/nt/grc20` (`origRealm`, `guardHome`): the closest relative. A teller only works inside the realm
  that created the token, with the `#sub` suffix dropped. Gembok generalises that realm-bound check into a
  reusable `Lock`, with ready-made `Counter` and `Map`.

## Running the tests

Requirements: the Gno v1.8 toolchain (`gno`, `gnodev`, `gnokey`; these results used v1.8.0), with
`GNOROOT` pointing at the Gno source tree that came with it.

```sh
export GNOROOT=~/.gno/src            # the v1.8 toolchain needs it
gno lint ./...
gno test ./...
```

Expected: `ok` for `./p/gembok`, `./p/gembok/peta`, `./r/gembok` and `./r/timbang`.

- `p/gembok`: 9 unit tests (owner can mutate; nil, user, forged, stale and zero-value realms refused;
  `#sub` identities accepted; no pun through `any`; `Lock` as a building block) and 5 filetests in
  `p/gembok/filetests/`:
  - `z1`: a foreign realm showing its own live `cur` is refused;
  - `z2`: the type pun is refused before running;
  - `z3`: the whole attack matrix in order, against the demo realms;
  - `z4`: the S21 limit, documented;
  - `z5`: writing another realm's variable is refused.
- `p/gembok/peta`: 2 tests (map operations; forged, nil and zero-value refused).
- `r/gembok`: 2 tests (the namespace is read from the realm's own path; the front page links to all six packages).
- `r/timbang`: 12 gas probes. Run `gno test -v ./r/timbang` to see `--- GAS:` per test.

Dependencies such as `p/nt/avl/v0` are downloaded by `gno` from `rpc.gno.land` on first use. Note that
`gno test -run <pattern>` skips filetests unless the pattern matches `<dir>/<file>` segment by segment,
so run the package without `-run` to include them.

To watch it on a local chain:

```sh
gnokey add demo   # once, if your local keybase is empty: gnodev pre-funds every key in it
gnodev .          # from this directory; gnoweb at http://127.0.0.1:8888
```

Then, in another terminal:

```sh
NS=g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5
TX="-gas-fee 1000000ugnot -gas-wanted 50000000 -broadcast -chainid dev -remote 127.0.0.1:26657"
gnokey maketx call -pkgpath gno.land/r/$NS/brankas -func Tambah   $TX demo  # legit deposit
gnokey maketx call -pkgpath gno.land/r/$NS/maling  -func S01Polos $TX demo  # works: polos changes
gnokey maketx call -pkgpath gno.land/r/$NS/maling  -func S02Kunci $TX demo  # refused by Gembok
```

Then open http://127.0.0.1:8888/r/g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5/gembok (front page),
`/brankas` and `/maling`.
Every attack is a function on `maling` with the row's name (`S01Polos` … `S21GantiKunci`).

The source uses gnodev's test namespace (`g1jg8mtutu9khhfwc4nxmuhcpftf0pajdhfvsqf5`, the `devtest` key).
For Onyx, the namespace was rewritten to the deployer's address before `addpkg`. Only top-level files of
each package were deployed: `filetests/` and sub-packages stay in the repo. `r/timbang` was not deployed.

## Layout and names

| Path | Meaning |
|---|---|
| `p/gembok` | *gembok* = padlock. `Lock`, `Counter`, unit tests, and the cross-realm filetests in `filetests/` |
| `p/gembok/peta` | *peta* = map |
| `p/pembanding` | *pembanding* = for comparison: `Polos` (*plain*) and `Implisit` (*implicit*, design A) |
| `r/brankas` | *brankas* = safe / vault. Objects: `kunci` (*lock*), `buku` (*book*), `peta`. `Tambah` = deposit, `Kunjungi` = visit |
| `r/ceroboh` | *ceroboh* = careless. `Ganti*` = replace, `Bocor` = leak |
| `r/maling` | *maling* = thief |
| `r/gembok` | the front page of the live demo (links only) |
| `r/timbang` | *timbang* = scales (gas bench, not deployed) |
| `evidence/` | raw results: matrix logs per transaction, gas tables, gpas verdicts, rendered pages |
