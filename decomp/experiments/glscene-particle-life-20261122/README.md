# GLScene Particle Lifetime Collection

Fresh compilation of `GLParticleFX.pas` from carrier `pascal-glscene-effects-153` and a detailed MAP confirm two `TPFXLifeColors` bodies totaling 83 unique bytes: 18 bytes in the frozen index at `[0088C214,0088C226)` for `GetItems`, and 65 bytes outside the index at `[0088C240,0088C281)` for `MaxLifeTime`.

In both builds, the manager's `MaxParticleAge` slot leads to a wrapper that passes the collection from a concrete class field. The manager constructor confirms the field offset and collection ownership. In stock Pascal the collection inherits from `TCollection`, whereas in the target EXE the chain passes through `TOwnedCollection`. Two direct calls are confirmed by full-body matching of `TCollection.GetItem` and `TCollection.GetCount`. RTTI confirms `LifeTime: Single` at offset 20 in each collection item. `MaxLifeTime` calls the proven `GetItems`.

`proof.json` stores source bodies, MAP and full CFG boundaries, owners, ABI, verified relocation targets, and exact byte replay. `inputs-sha256.json` pins verification inputs. Re-running `python decomp/experiments/glscene-particle-life-20261122/verify.py` checks the report and installed layer via fresh compilation.

Full checkpoint, source-edit check, and particle behavioral verification remain open. Collection edits require separately testing an empty collection, selecting the lifetime of the final element, and invoking via the manager in the full EXE.
