# Icon's own test suite

These programs are from the test suite of Icon 9 itself: the directory
`tests/general` of the Icon distribution, as it is at
[github.com/gtownsend/icon](https://github.com/gtownsend/icon), commit
`8434b6e` (4 October 2025).  That material is in the public domain.

Most of that suite was already here: Jcon took much of its own suite
from it, and that is the group `jcon`.  Of the 89 programs of
`tests/general` that have expected output (`name.std`), 67 have the name
of a program of `jcon`.  Of those, 33 are the same file.  The other 34
are Jcon's versions, which are left as they are.  The 22 that Jcon's
suite does not have are here, or in `not-run`:

| Where | Programs | What they are |
|---|---|---|
| `icon` | 13 | programs that any correct Icon should run as `icont` does |
| `icon/arizona` | 7 | programs whose output depends on Arizona's Icon, or on the machine |
| `../not-run` | 2 | programs that need functions written in C, which only Arizona's Icon can load |

`correctness/run` runs `icon` when it is given no group, and
`icon/arizona` when it is named:

    correctness/run icont icon/arizona

## The programs

A program is in `icon` unless something it writes is Arizona's Icon's
own.

| Program | Group | Notes |
|---|---|---|
| `checkc` | `icon` | |
| `coexpr` | `icon` | |
| `gc1` | `icon` | it fills and collects storage, but writes nothing that depends on how |
| `gc2` | `icon` | |
| `lgint` | `icon` | Icon's version, which `icont` finishes; Jcon's, in `not-run`, also computes powers so large that it does not |
| `mega` | `icon` | |
| `over` | `icon` | |
| `pdco` | `icon` | |
| `spellnum` | `icon` | |
| `techo` | `icon` | |
| `tprintf` | `icon` | |
| `traps` | `icon` | |
| `variable` | `icon` | `var` in Icon's suite |
| `checkfpc` | `icon/arizona` | how reals are written, which the book leaves to the implementation; the program says so itself |
| `cotransmit` | `icon/arizona` | `transmit` in Icon's suite; the layout of `icont`'s trace |
| `ilib` | `icon/arizona` | `simage` writes the elements of a set in the order they have in Arizona's Icon |
| `kwds` | `icon/arizona` | `&features`, `&collections`, `&regions`, the values of the keywords for mouse events, and `&progname` |
| `overflow` | `icon/arizona` | the overflow of reals, which it takes to be IEEE doubles, and how reals are written |
| `recent` | `icon/arizona` | it reads a directory with `open(".")`, and names the files of Icon's `tests/general`; Jcon's version is in `not-run` |
| `tracer` | `icon/arizona` | the layout of `icont`'s trace, as in the group `messages` |
| `cfuncs` | `not-run` | it loads functions written in C (`ipl/cfuncs`) with `loadfunc` |
| `extlvals` | `not-run` | it loads functions written in C, and uses their external values |

The names `kwds`, `lgint` and `recent` are also those of Jcon's
versions in `not-run`.

## What was changed

The programs and their `.std` files are as they are in the distribution,
except as follows:

- `ilib`, `mega`, `spellnum`, `techo` and `tprintf` link modules of the
  Icon program library.  Those modules, and the ones that they link, are
  in `lib`, from `ipl/procs` of the same commit, and are unchanged.
  Each program has lines `#= library` at its end that name them.
- `recent` reads `concord.dat` and looks for `recogn.dat` and `Makefile`
  in its directory.  Those three files are in `arizona/lib`, from
  `tests/general`, and are unchanged.  `recent` has lines `#= file` at
  its end that name them.
- The lines were added at the end so that no line number in a trace or
  an error message moves.
- In `kwds.std`, the line for `&progname` is `./kwds.exe`, not `./kwds`.
  That is the name by which `correctness/run` runs it.  `icont` wrote the
  new line.
- `var` and `transmit` are renamed `variable` and `cotransmit`, since
  `messages` and `language` have programs of those names.  The trace
  that `cotransmit` writes names its file, so `icont` wrote its `.std`
  again.  That differs only there: a trace gives the last 13
  characters of the file's name, `otransmit.icn`.

`icont` 9.5.25a gives each program's `.std` exactly, under
`correctness/run`.

## What was not taken

Nothing else in `tests/general` is a program with expected output:

- `env`, `features` and `hello` have no `.std`: they report how Icon was
  built.
- The `tpp` files test `icont -E`, its preprocessor.
- `Test-opts` and `options.ok` test `icont`'s command-line options.
- `Test-icon` and `Makefile` are the suite's own harness.  `Makefile`
  is also one of the files that `recent` looks for.
