# Performance: how fast programs run

    performance/run [-n runs] [-md file] impl... [-- name...]

times each program under each implementation, and writes the CPU
seconds, user and system together.  The first implementation is the
standard: the others' times are also given as multiples of its.  So

    performance/run icont jcon goconc

compares two implementations with Arizona's.  `-md` writes the tables as
Markdown too.

| Program | What it is | What is timed |
|---|---|---|
| `concord` | a concordance | 4 copies of its input |
| `deal` | bridge hands | 100,000 hands |
| `ipxref` | a cross reference of an Icon program | 64 copies of its input |
| `queens` | the N queens, with backtracking | a board of 12 |
| `rsg` | random sentences from a grammar | 100,000 poems |
| `tgrlink` | joins the line segments of a map | 10 runs |
| `geddump` | prints a genealogical database | 10 runs |
| `fib` | recursive calls | |
| `loop` | a loop of integer arithmetic | |
| `susp` | a procedure that suspends | |
| `scan` | string scanning | |
| `recgen` | recursive generators | |

The first five are Icon's standard benchmarks, with larger inputs than
usual since machines are faster, and the next two are Jcon's.  The last
five are small, and each tries one thing.

Translating is not timed.  Starting the program is, so for an
implementation that is slow to start, such as one on the Java virtual
machine, that is much of the time of the smaller programs and of the two
that are run ten times.

## The outputs are checked

A fast wrong answer is no use, so each program's output is compared first
with the checksum in `sums`.  If it differs, the program is reported and
not timed.  The standard benchmarks also write about the implementation
and its storage; that is left out of the checksum.

After changing a program or its input, make `sums` again:

    performance/run -s icont >/tmp/sums && mv /tmp/sums performance/sums
