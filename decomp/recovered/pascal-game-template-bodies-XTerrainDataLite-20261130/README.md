# XTerrainDataLite (source revision of two template bodies)

`XTerrainDataLite.pas` declares the real `TXTerrainDataLite` (VMT 0x59B6BC, size 0x28, parent TObject) and
implements two of its methods whose bodies are accepted: `Destroy` (0x59B724) and `sub_0059BA44`. The other
methods it calls stay native and are declared as `dep_<VA>` boundaries, as in every template round.

The field declarations are the source of the unit's anonymous dynamic-array TypeInfo records `.2`..`.5`.

Eliminated dependency: the borrowed views `GB0059B724.TX` and `GB0059BA44.TX` for these two bodies.
Remaining: the other TXTerrainDataLite methods live in other template layers (82, 89, 31, 72, 78, 90, 93, 131,
133, 153 and the save-replay layers 14/15/41) with their own views; moving them here is a later revision.
Behavior and source-edit tests: pending.
