# State machine library compile, flush, load, and reload

Four linked Pascal bodies yield 650 unique indexed bytes at `006C4050`,
`006C40E4`, `006C4178`, and `006C422C`. `verify.py` checks fresh Delphi 7
source, MAP, compiler/native CFG, exact link replay, ABI bindings, interval
ownership, and frozen inputs. The borrowed library and state VMT remain native
boundaries. The full mixed EXE and edited runtime behavior are separate gates.

Initial source matched body size but reversed the branch order after comparing
the library item to the active machine. Inverting that condition produced exact
instruction boundaries and bytes for compile/flush; the same shape matched
load/reload with their global-update tail. No source credit is assigned to the
native methods or local probe bodies.
