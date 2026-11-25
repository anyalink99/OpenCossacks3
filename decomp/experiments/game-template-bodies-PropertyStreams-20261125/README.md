# Binary streams for game properties

PropertyStreams.pas implements the base two-byte property header and the native field order for its game property subclasses. The paired ReadFromStream and WriteToStream methods use Delphi Classes.TStream and share their base implementation. Each class is a borrowed view; field widths and offsets describe existing game objects, and serialized fields maintain their original order. The game retains ownership of stream lifetime, strings and the two collision mesh string setters. Direct text encoding and decoding use native helpers. Unknown numerical fields retain their offsets as names.

To edit field serialization, change the paired methods and follow the full-image source-edit workflow in CONTRIBUTING.md. The verifier checks compiled MAP, native VMT slots, complete CFG, ABI and exact relocation replay. A format change requires testing against actual saved data. Edited behavior remains pending.
