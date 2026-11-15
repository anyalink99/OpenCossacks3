# GLScene Imposter Coronas and Damping

This layer installs 14 bodies from the June 2004 GLScene SVN archive for 856 indexed native bytes. The original units and archive fingerprints are recorded in upstream.json.

The imposter code covers collection construction, notification and lookup, sample count and sample indices. The collection constructor retains the native item class and uses Delphi 7's conditional construction sequence. The sample setter and collection notifications preserve the native RTTI and virtual call sites. The collection's native initialization metadata confirms the managed tangent array at offset 28 with 12-byte elements. Allocation of the remaining imposter objects and rendering stay in the game image.

The damping code reads, writes and applies the three Single coefficients. Native published RTTI identifies the three fields at offsets 24, 28 and 32. The methods retain Delphi reader and writer entries. The two inertia name and description methods use their corresponding native virtual slots and exact original string literals. The rest of the inertia behavior, including its construction, stays in the game image.

Run the verifier from the repository root after setting up Delphi 7. It compiles the original Pascal, checks detailed MAP ownership, complete control flow, field layouts and external bindings, and replays each body at its native address.

```powershell
python decomp/experiments/fast-behaviours-156/verify.py
```

The aggregate build uses this source layer through project.json. To exercise a source edit, change one of the installed method bodies and use the candidate build described in CONTRIBUTING.md. Source-edit and runtime verification are pending. Exercise loading and saving the damping coefficients, changes in rotational and translational damping, and imposter sample notifications on a separate owned executable and asset snapshot.
