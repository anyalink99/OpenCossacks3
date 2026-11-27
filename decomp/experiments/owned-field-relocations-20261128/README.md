# Relocation words of source-owned pointer fields

1,066 PE HIGHLOW words (2,132 bytes) of the `.reloc` table whose relocated four-byte field in CODE is already generated
by an installed source (VMT header pointers and method slots, declared data pointers, operands of installed bodies)
while the word itself was still opaque. A relocation word is determined by its field address: type 3 and the field's
12-bit page offset. [producer.py](producer.py) emits `dw (3 << 12) | (FIELD & 0xfff)` from the field address; the
original relocation catalog only places the word ([placement.json](placement.json), checked again by the physical
adapter). [selection.json](selection.json) records each field and the owner the inventory before installation showed for
all four field bytes (one owner). Words or fields inside other participants' active claims are left out. The producer,
compose and replay are those of [declared-rtti-relocations](../declared-rtti-relocations-20261126/README.md);
[verify.py](verify.py) inverts every selected word and reassembles the relocation chunk.
