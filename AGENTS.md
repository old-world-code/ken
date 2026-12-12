# Working on ken

Keep the default `make` target an on-demand fetch of the pinned
`Research-PDP7-Snapshot-Development` checkout. Keep `pdp7/` ignored and keep
the translation in this repository. Run `make` twice after changing the fetch.

Translate the PDP-7 assembly in small, traceable commits. In each C function,
identify the original file and label or line range it corresponds to. Preserve
the original call order. When an operation has no modern x86-64 counterpart,
explain the difference in the corresponding function and explicitly return.
Keep those calls in the debugger's execution path.

Use PDP-7 sources for the translation. First Edition Unix for the PDP-11 is a
separate reference. Keep the upstream attribution and license notices that
apply to translated code.
