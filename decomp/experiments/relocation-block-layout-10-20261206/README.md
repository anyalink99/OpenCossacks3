# PE Relocation Block Headers and Alignment

After installing the 25 HIGHLOW entries, the builder can derive the size or alignment of ten additional blocks. Block length is determined by the count of declared entries. Delphi pads an odd entry count with an `ABSOLUTE` word so the total block size is divisible by four.

Twelve intervals add 32 bytes in the `.reloc` section. Verification inverts these bytes in the input template and checks the entire rebuilt section against the reference binary. [Intervals](recovery-targets.json) · [Build result](proof.json).
