# Bounded environment serialization increment

38 complete Pascal bodies are installed by `save-replay-06`: **9,438 indexed +
98 separately proved cleanup bytes = 9,536 full native bytes**. The user limit is
10,000 full bytes; the verifier enforces this limit. The fixed index and denominator
are unchanged. The unmatched light-item accessor `00592B50` remains native.

## API and native ownership

`C3EnvironmentState` provides paired environment, calendar, sky/fog, air/wind,
cloud and light stream methods, with the state transitions they call. All class
declarations are borrowed native ABI views. Their constructors are used only for
owned fixtures; do not allocate/copy/free native owning objects through these views.
Child pointers, material/color/coordinate links, scene services and lists are
borrowed. `TLightsPart.Add` delegates allocation to the original native scene
factory with the native light class reference.

The cloud `is` checks bind to the real native `TXCloud` VMT (196-byte instance).
The probe's exported class-identity function keeps Delphi from discarding the weak
class reference. This is identity evidence, not permission to allocate an owning
native cloud from the borrowed declaration. The eight-byte cloud-block `ValueE0`
slot is cleared to all-zero bits here; its wider semantics are not established.
External globals alias native class/default-vector/default-blend storage; their
standalone source initializers are not installed.

Fixture helpers are uninstalled and earn no source credit. Their models require
explicit `EnvironmentFixtureModels := True` or an assigned callback; otherwise
native boundaries raise in a standalone DLL. The complete EXE links their calls
to the named native entries. The borrowed camera fields are exposed as raw
32-bit values and flags; these declarations do not establish owning camera layouts.

## Format and preserved behavior

- The environment prefix is 34 bytes: two flags, two Words, three raw DWords,
  two Words and three raw DWords. Calendar, sky, air, clouds, composite, camera and
  lights follow only when the matching native object is present. The lens filename
  is last. Presence is determined by object configuration, not a new presence mask.
- Calendar wire data is 21 bytes: six Words (year/month/day/hour/minute/second),
  two Singles at +14/+18 and one flag. DateTime itself is a Double at +8. Loading
  calls six validated setters in order and preserves the current milliseconds.
  An invalid intermediate date can reject a month change: loading April 30 over
  January 31 retains January and then sets day 30. No corrective reordering is added.
- Sky/fog writes two flags, two groups of five Singles and two 32-bit modes (58
  bytes), then its native child payload and material filename. Each color has
  only three serialized components; the fourth remains untouched on load.
- Air/wind has a 73-byte fixed payload followed by its name. It stores weather
  values/intervals, flags, target/start wind vectors and start times. The stream's
  start-state values overwrite intermediate setter updates in the original order.
  Weather uses the native 0..99 clamp. The transition stamp is day-of-month * 24 *
  60 * 60 plus hour/minute/second, not an absolute elapsed-time counter.
- Clouds write only active native cloud children. Loading resets matching children
  and uses the original modulo-child-count addressing. Zero-child errors, short-read
  behavior and update/cleanup ordering are not repaired by this recovery.
- Lights write the count of non-null slots, then each populated slot's colors,
  attenuation, style/shining, coordinates, cutoff and name. The reader deliberately
  writes the fourth specular value to component **2 again**, preserving the native
  discrepancy with the writer's four-component order. List access/factory and
  light/material notifications stay native.

String encoding, complex composite settings and child/material/scene behavior
remain in named native or previously recovered backends. This increment does not
finish scene/environment recovery or the entire save/replay subsystem.

## Reproduction and supported edit

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-06/verify.py
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-06/edit_demo.py --storage YOUR_OWNED_SHORT_STORAGE
```

Short storage is the existing owned directory initialized by
`object-graph-03/validate_short.py`; it avoids Delphi 7 nested-path limits. No failed
build directories are deleted. The edit demo changes only `TAirPart.SetWeather`'s
maximum 99 to 98, builds the complete EXE, requires exactly one changed operand
byte and runs updated fixtures. Same-layout operand edits are supported; changed
instruction/address layouts require a fresh complete proof.

164 owned Delphi fixture assertions cover calendar validation/wire order and
milliseconds, invalid intermediate dates, environment header/optional clock,
air/wind state overwrite order and sky/fog wire fields. Strings, lens assignment,
scalar/fog/color helpers and one sky child marker use explicit opt-in models.
These checks do not establish native backend equivalence, complete cloud/light
payload behavior or natural game loading/rendering. Full bodies for those methods
are independently byte-proved against the original. Compiler outputs and timing
records remain outside Git.
