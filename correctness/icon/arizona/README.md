# Icon's own tests that depend on Arizona's Icon

These programs are from Icon 9's test suite.  Their output depends on
things that are Arizona's implementation's own, or the machine's, such
as:
- the order of a set;
- how reals are written;
- storage keywords such as `&regions`;
- the layout of a trace.

`correctness/run` runs them only when asked:

    correctness/run icont icon/arizona

[../README.md](../README.md) says where they came from, why each is
here, and what was changed.  `lib` has the files of Icon's
`tests/general` that `recent` reads.
