# Correctness: whole programs

Each test is an Icon program, `name.icn`, and what it writes when
`icont` 9.5.25a has translated it, `name.std`: its standard output and
its standard error together.  A program passes if it writes exactly that.

    correctness/run [-t secs] [-k dir] [-u] impl [group | group/name ...]

| Group | Programs | What they are |
|---|---|---|
| `language` | 30 | the features of the language and their combinations |
| `jcon` | 81 | Jcon's test suite, much of which is that of Icon 9 |
| `icon` | 13 | programs of Icon 9's own test suite that Jcon's lacks |
| `icon/arizona` | 7 | more of those, whose output depends on Arizona's Icon or on the machine |
| `messages` | 81 | run-time errors, tracebacks, `&trace`, `display` and `&dump`, with the text that `icont` writes |

`language`, `jcon` and `icon` are run if no group is named.
`icon/arizona` and `messages` must be asked for:

    correctness/run icont messages icon/arizona

The book says what an error message or a trace contains and not how it
is laid out, so an implementation can fail all of `messages` and be
right.  The group is for one that means to write what `icont` does, as
`icon/arizona` is ([icon/README.md](icon/README.md) says why each of its
programs is there).  The
[conformance suite](../conformance/README.md) checks the errors
themselves, by number.

## When a program fails

`-k dir` keeps what the failed programs wrote, as `dir/group-name.out`,
to compare with `group/name.std`.  Not every difference is a fault.
These are allowed, and some programs show them:

- **How reals print.**  The book leaves the number of digits to the
  implementation.  `jcon/checkfpx`, `jcon/ck`, `jcon/reallit` and
  `language/big` fail in Jcon for this alone or mostly.
- **The number of arguments of a function.**  `jcon/nargs` writes
  `args(f)` for every function; `open` differs between implementations,
  and depends on whether they have graphics.
- **Serial numbers** in the images of structures, as in `list_3(100)`:
  `jcon/fncs` and `jcon/struct`.

`jcon/substring` and `jcon/lists` expect what `icont` gives for a section
that runs past the end of a string or list, such as `s[3+:-8]`.  There
`icont` departs from the book: see `section.*` in the conformance suite.

Where Jcon's own expected output was different from `icont`'s, for these
reasons or others, it has been replaced by `icont`'s.

## Adding a program

Put `name.icn` in a group and have `icont` write `name.std`:

    correctness/run -u icont language/name

Look at what it wrote.  `name` must be letters and digits, as some
implementations make a class or a module of it.  The program is run in a
directory that has only its own files, `name.*`:

- `name.dat`, if there is one, is its standard input; otherwise that is
  empty.
- A line `#= args ...` in the program gives its arguments.
- A line `#= library SRC DEST` has the file `SRC` of the group (by custom
  in `lib`) put beside the program as `DEST` and prepared for linking.
- A line `#= file SRC DEST` has the file `SRC` of the group put beside
  the program as `DEST`, for the program to read.

The program is run as `./name.exe`, which is then its `&progname`.

A program should not depend on the time, the machine, the order of a set
or table, or whether the implementation has graphics.

## Programs that are not run

`not-run` keeps seven programs of Jcon's suite, and two of Icon's, that
cannot be tests here:

| Program | Why |
|---|---|
| `lgint` | `icont` does not come to its end: it computes a very large power for ever.  Its `.std` is Jcon's |
| `toby` | `i to j` at the limits of integers, where `icont` loops.  Its `.std` is Jcon's |
| `kwds` | writes every keyword, storage and times among them |
| `recent` | depends on the directory and the environment it is run in |
| `loadfunc`, `load1`, `load2` | load functions written in Java (`loadfunc.sh` ran the test) |
| `cfuncs`, `extlvals` | Icon's: load functions written in C, from the Icon program library's `cfuncs` |
