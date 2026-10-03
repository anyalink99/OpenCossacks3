# Reconstruction toolchain provenance

The Rust matching, Pascal parser, type-layout and compiler-generation code,
compiler inputs, tests and upstream documentation originate from
https://github.com/pakompom/SpaceRangersHD_decomp at commit
`28766d75a4a22c6700fb60cf9e6d0c695cc5edfa`.

These components are MIT licensed; see `LICENSE`. No recovered Space Rangers
game source or reference database is included here. The files in
`toolchain/delphi/native-*.tsv` are upstream examples and must not be used to
prepare a Cossacks compiler. Cossacks initially uses the unmodified compiler.
The upstream documentation describes its completed Rangers target, not the
status of this project.

Local changes add native Windows compilation, a Cossacks program entry,
Ghidra export and target analysis. Compiler executables, DCUs, reference game
files and build caches stay in ignored local directories.

`undelphi` is a pinned dependency from https://github.com/ATRAPSLLC/undelphi,
revision `e06e0aa3e32d2ef8f650b3bf55b8a74e333da41a` (Apache-2.0). It supplies
the metadata parser used by `decomp metadata`. Its license and notice remain
with its Cargo dependency checkout; its code is not copied into this project.

Related GLScene code was inspected in a local ignored checkout of
https://github.com/cutec-chris/GLScene at commit
`9f4613144017cf2df2aaa6884adde2b948afccae` (`Source/base/xcollection.pas`,
`Source/glscene.pas`). Names and collection/scene patterns are useful clues,
not proof of the game's exact revision. The inspected code differs from the
game in parent classes, layouts and nil handling. No whole GLScene unit is
vendored: the small Pascal implementations are checked against game bytes.
