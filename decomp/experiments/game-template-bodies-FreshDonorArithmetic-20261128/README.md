# Group extent and three-digit decode

The group extent body uses the start and end at offsets $3C/$40 of the borrowed range view and scales the inclusive span by the Single at group offset $88. The accepted donor at 007BEAC4 uses the same expression with the range fields at $48/$44 and scale at $8C.

The three-byte decoder combines the bytes with shifts of six and three bits and bitwise OR. Its implementation and body match the accepted donor at 00521388. The input is a borrowed three-byte array and the routine modifies no memory.

Run verify.py to compile the units with Delphi 7, read the detailed MAP, check native and compiled CFGs and replay each full body. The named Pascal interfaces in the source units can be edited and built using the source-edit workflow in CONTRIBUTING.md. Edited-image and game runtime checks are pending.
