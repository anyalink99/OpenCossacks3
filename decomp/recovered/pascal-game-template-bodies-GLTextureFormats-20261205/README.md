# DDS texture upload 0x88E474 (source revision, no byte credit)

`GB0088E474.pas` is round 120's unit with the data stand-in `dep_008FB064` replaced by GLScene's typed constant
cTextureFormatToOpenGL: array[1..14] of Integer (declared at unit level, GLScene declares it local to
TGLTexture.OpenGLTextureFormat); `GC0088E474.pas` is round 120's companion unchanged. The compressed table stays the
`dep_008FB09C` stand-in (its bytes are owned by initialized-globals-20261130). Eliminated dependency: `dep_008FB064`.
Behavior and source-edit tests: pending.
