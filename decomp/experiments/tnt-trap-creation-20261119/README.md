# TNT Window Trap Constructor

`TWinControlTrap.Create` and `IsUnicodeCreationControl` are installed totaling 178 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay are verified. Constructor verification confirms restoring Delphi exception registration and the addresses of the three bound window procedures. [Bounds](forecast.json) · [Proofs](proof.json)

The trap allocates window-procedure instances and subscribes to control destruction notifications. Checking the control under creation uses a borrowed temporary reference and inspects the existing handle. Freeing the instances remains managed by the destructor.

After editing, build the [full EXE](../../recovered/README.md). Test trap creation, component destruction, and handle checking during window creation or recreation. These checks remain pending.
