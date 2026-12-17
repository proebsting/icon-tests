# icon-tests

Tests of implementations of the
[Icon programming language](https://www2.cs.arizona.edu/icon/), for
anyone who has one.  There are three suites, each of which can be used
without the others:

| Suite | What it asks | What it gives |
|---|---|---|
| [conformance](conformance/README.md) | Does the implementation have the language's features, and do what the book says where implementations tend to differ? | a line of JSON for each of 334 checks, with the passage that requires it |
| [correctness](correctness/README.md) | Do whole programs write what they write under Icon 9? | `ok` or `FAIL` for each of 212 programs |
| [performance](performance/README.md) | How fast do programs run, and how does that compare? | a table of CPU times for 12 programs |

The conformance suite takes its answers from the definition of the
language, so even Arizona's `icont` fails some of its checks.  The
correctness suite takes them from `icont` 9.5.25a, so it also sees
differences that the language allows.
[doc/CONFORMANCE.md](doc/CONFORMANCE.md) says what defines Icon and how
to tell a departure from a difference that is allowed.

## Running them

    conformance/run -o results.jsonl icont
    conformance/report results.jsonl

    correctness/run icont
    performance/run icont jcon

The scripts need a POSIX shell, `awk`, and `perl` (for time limits), as
macOS and Linux have.  They write only in temporary directories.

## The adapters

`icont` and `jcon` above are adapters: small files in `impl` that say
how to use an implementation.  All three suites use the same ones.

| Adapter | Implementation | Variables that say where it is |
|---|---|---|
| `icont` | Arizona's Icon 9 | `ICONT`, if `icont` is not on the path |
| `jcon` | Jcon, with its default options | `JCONT`, if `jcont` is not on the path |
| `jcon-fd` | Jcon with `-f d`: tracing and error conversion | `JCONT` |
| `goconx` | gocon's interpreter of ucode, by way of `gocont` | `GOCONT`, if `gocont` is not on the path |
| `goconc` | gocon's translation to Go | `GOCONC`, if `goconc` is not on the path; `GOCON`, gocon's sources, if they are not beside this directory |
| `gcon` | Gcon, a dialect that also takes Icon programs | `GCON`, if `gcon` is not on the path |
| `gicon` | Gcon built as Icon 9.5 alone | `GICON`, if `gicon` is not on the path |

### Testing an implementation

To test another implementation, write an adapter for it, in `impl` or
anywhere else, and give its path in place of a name:

    correctness/run ~/myicon/adapter

An adapter is a piece of shell script.  This one is enough for an
implementation whose command is like `icont`:

```sh
IMPL=myicon
CONFIG=default
build() { myicon -s -o "$2" "$1"; }
```

- `IMPL` names the implementation, and `CONFIG` the way it is used: both
  are put in the results.
- `build SRC EXE` translates the program `SRC`, a file in the current
  directory, to `EXE`, a file that can be executed and takes the
  program's arguments.  It fails if it cannot.  If the implementation
  makes nothing that can be executed, have `build` write a shell script
  that runs the program.
- `library SRC`, which an adapter may define, prepares the module `SRC`,
  in the current directory, to be linked by a program, as `icont -c`
  does.  It is not needed if the implementation links source.

## Where the tests come from

The conformance checks, and the programs of `correctness/language` and
most of `correctness/messages`, were written for gocon, an
implementation of Icon in Go.  They are under the MIT licence
([LICENSE](LICENSE)), as is everything not named below.

These came from Jcon, the Java implementation of Icon by Gregg Townsend
and Todd Proebsting, at commit `ef8cd16`, and are under its licence
([LICENSE-jcon](LICENSE-jcon)): `correctness/jcon`,
`correctness/not-run` but for `cfuncs` and `extlvals`, `cxtrace`, `traceback`, `tracing` and `var` in
`correctness/messages`, and the programs and data of
`performance/programs` but for `fib`, `loop`, `recgen`, `scan` and
`susp`.  Many of those were in turn Icon's: a line `#SRC:` in a program
says where Jcon had it from (`V9GEN` and `V9SAM` are the test suite and
the sample programs of Icon 9, and `IPL` is the Icon program library).

The programs of `correctness/icon`, with `cfuncs` and `extlvals` in
`correctness/not-run`, are from the test suite of Icon 9 itself, in the
Icon distribution, which is in the public domain.  So are the modules of
the Icon program library in `correctness/icon/lib`.
[correctness/icon/README.md](correctness/icon/README.md) says which
commit they came from, and what was changed.
