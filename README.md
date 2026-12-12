# ken

Ken Thompson's PDP-7 Unix, line by line and function by function, in modern C. The goal is a tiny bootable OS whose execution you can follow in GDB.

```sh
make
ls pdp7
```

`make` checks out the pinned PDP-7 research branch from [Unix History Repository](https://github.com/dspinellis/unix-history-repo) into `pdp7/`. A second `make` leaves your checkout alone.

Start with `pdp7/s1.s` and `pdp7/init.s`. Translate a small piece at a time. Leave a pointer from every C function back to its original file and label. Keep the call order, even when an x86-64 placeholder just returns. A breakpoint should still take you through the original sequence.
