# Real unit OSWSoundFileObjects for TOSWWAVFile.CreateCopy (source revision, no byte credit)

Second revision layer of the unit (the first, game-template-bodies-OSWSoundFileObjects-20261202, holds the MP3/OGG
loaders). `OSWSoundFileObjects.pas` repeats that revision's declarations of the unit's first five classes (owner
decision V1) without the MP3/OGG loader overrides, adds TOSWWAVFile's CreateCopy override (VMT slot 5, 0x51323C,
round 203; GLScene's TGLWAVFile.CreateCopy: inherited copy, then the wave format and a copy of the data array) and
implements it. `OSWApplicationFileIO.pas` declares the fork's TDataFile (GLScene ApplicationFileIO, methods made
virtual by the fork) with its virtual methods in their native slots: Create 3 (0x4C3D2C), Capabilities 4 (0x4C3D90),
CreateCopy 5 (0x4C3DA0), LoadFromFile 6 (0x4C3DC0), SaveToFile 7 (0x4C3E5C), LoadFromStream 8 and SaveToStream 9
(abstract, AbstractError in the native VMT), and the GetOwner override (dynamic -1, 0x4C3D9C); placeholders bound to
the native bodies (owner decision V2). The inherited CreateCopy call binds to 0x4C3DA0 (targets.json).

Anonymous TypeInfo: TOSWSoundSampling `.1`, TOSWSoundFile `.2`, TOSWWAVFile `.3` and its data `.4` (native 0x512BB4,
`array of Byte`, unit OSWSoundFileObjects, measured in the compiled image), referenced by the body's `Copy(Data)`;
`.5`..`.8` as in the first revision. A compiled-typeinfo-tails batch then owns `.4` (the last unowned anonymous record
of the unit).

Remaining: TOSWWAVFile.LoadFromStream (0x513284) stays round 294's only row; the classes' other methods stay in their
rounds. Behavior and source-edit tests: pending.
