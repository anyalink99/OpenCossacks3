# SynEdit fonts and highlighter data

The pinned Pascal carrier supplies font setup and drawing methods, the
editor painting callback, and typed highlighter and search data. The
verifier checks virtual slots and paired calls for the shared font manager,
search setter, character sets, glyph distances and filter resource.

The VCL and Windows font state remains native-owned. Source-edit and
runtime behavior tests remain pending.
