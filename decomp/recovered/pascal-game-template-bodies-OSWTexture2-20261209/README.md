# Real unit OSWTexture, revision v2: the cube map image's Assign (source revision v2, no byte credit)

v2 (CLS21, wave 14): TOSWCubeMapImage's published section PicturePX..PictureNZ (TypeInfo 0x4E76FC) with the
accessors as boundaries of the installed bodies GetPicture 0x4EB578 / SetPicture 0x4EB560 (dep_<VA>). Everything else
as v1.

`OSWTexture.pas` declares the unit's first ten classes in their native order: TOSWColor (VMT 0x4E6CF0),
TOSWTextureImage (0x4E6F54, size 0x28), TOSWRefTextureImage, TOSWTextureImageEditor, TOSWBlankImage,
TOSWPictureImage, TOSWPersistentImage, TOSWPicFileImage, TOSWDDSImage and TOSWCubeMapImage (0x4E7690, size 0x60),
then TOSWTexture as the images' owner type. TOSWTextureImage (17 VMT slots, two of them fork additions declared as
slot placeholders bound to native bodies, owner decision V2) and TOSWCubeMapImage have complete field layouts; the
others are type stubs (Q-META6-1 A). Evidence is in the unit header. The companion unit `OSWMisc.pas` declares only
TOSWUpdateAbleObject (VMT 0x890110, size 0x18), the texture images' base class, for the VMT shape.

It implements one accepted body of round 81: TOSWCubeMapImage.Assign (0x4EB25C), GLScene's TGLCubeMapImage.Assign
extended with the fork's face file names. Lab check (DCC32 7.0, layer flags): 42 instructions, 0 differences;
InstanceSize 0x60 and InitTable distance 0x44 equal the native VMT.

Anonymous TypeInfo: one number per class declaration, before its fields: the ten classes `.1`..`.10`, then the cube
map image's managed static array of the six face file names `.11` (tkArray, 24 B, 6 x string, 0x4E7630), measured in
the compiled image. The library body links the class (`Pointer(TOSWCubeMapImage)`; a class only tested by `is` is not
linked by Delphi 7's linker), so the compile emits its VMT, whose InitTable names `.11`; a compiled-typeinfo-tails batch
with the InitTable witness (Q-ANONJ-2, COORDINATOR) then owns the record.

Boundaries: none (TPersistent.Assign and the System helpers bind by name). The class reference of the `is` test binds
under its real name (builder rule vmt-real-name-v1, Q-ANONJ2-2). Eliminated dependencies: round 81's view TC004E7644
for this body. Remaining: the unit's other routines (the image constructors, loaders and editors, TOSWTexture and the
texture enumerations' users), OSWMisc's bodies (installed by the svn-2003-12-31-GLScene layer). Behavior and
source-edit tests: pending.
