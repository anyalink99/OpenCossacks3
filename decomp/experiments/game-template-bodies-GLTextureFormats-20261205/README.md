# Source revision: a DDS texture upload with GLScene's texture format table as a typed constant

No byte credit. The accepted row 0x88E474 (round 120, 764 B, `GB0088E474.TX.sub_0088E474`, IDR `_Unit355.sub_0088E474`) moves into the
revision layer [pascal-game-template-bodies-GLTextureFormats-20261205](../../recovered/pascal-game-template-bodies-GLTextureFormats-20261205/README.md).
The round declared `dep_008FB064: array[Byte] of Integer` (the read `[B9*4 + 008FB064h]` named the address 4 bytes
before the table); the revision declares GLScene's typed constant cTextureFormatToOpenGL: array[1..14] of Integer
(GLTexture.pas TGLTexture.OpenGLTextureFormat: name and pattern - the routine inlines its compression branch with
glHint(GL_TEXTURE_COMPRESSION_HINT_ARB, ..); the game's GLScene has 14 formats, Ord(tfRGB) = 1), at unit level
(COORDINATOR Q-DATA11-1). Native table 0x8FB068..0x8FB0A0; its last element 0x8FB09C is already owned
(initialized-globals-20261130 G008FB09C), so 52 B are new.
The builder is the FrameRecord revision's (round 315's with the d7-declared-global-spans-v1 addition, COORDINATOR
Q-DATA11-2: declared globals of targets.json get the dep_ span and array-low-bound extents); verify.py is the FrameRecord revision's verifier with COUNT/BYTES
1/764. Purpose: 52 B of the table (0x8FB068..0x8FB09C) through an initialized-globals copy with the array-low-bound pairing (Q-DATA12-1).
Behavior and source-edit tests: pending.
