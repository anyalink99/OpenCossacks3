# Owned 3DS importer destruction

The pinned editable Pascal classes release their owned material, object and
animation data. The native destructor entries are bound independently through
class names, instance sizes and relocated Delphi VMT slots. The verifier
compares complete source bodies and preserves the existing runtime lifetime
boundaries. Source-edit and runtime checks remain pending.
