# Real unit OSWSoundFileObjects for two template bodies (source revision, no byte credit)

`OSWSoundFileObjects.pas` declares the unit's first five classes in their native order, each with its complete field
layout: TOSWSoundSampling (VMT 0x512A14, size 0x14, parent TPersistent, published Frequency/NbChannels/BitsPerSample
with the defaults of its class RTTI), TOSWSoundFile (0x512B30, 0x10, parent TDataFile), TOSWWAVFile (0x512C2C, 0x30),
TOSWMP3File (0x512D38, 0x14) and TOSWOGGFile (0x512E44, 0x14), and implements two accepted bodies: the LoadFromStream
overrides 0x5134F0 (MP3, round 96) and 0x5135C8 (OGG, round 142); their statements are the rounds' accepted text with
the view classes replaced by the real ones (TStream of Classes, the sampling object through TOSWSoundFile.Sampling).
`OSWApplicationFileIO.pas` declares the fork's TDataFile (VMT 0x4C3060, size 0x0C) with GLScene's fields and its
abstract LoadFromStream (the fork's VMT slot holds the abstract-error routine); its other methods are not declared.

The layouts follow the classes' InitTables (TDataFile: string at 8; the data arrays at 0x2C, 0x10, 0x10), the class
sizes and round 294's view (TOSWWAVFile: TWaveFormatEx at 0x10, PCM offset/size at 0x24/0x28); TOSWSoundSampling's
fields are those its RTTI properties read and write (8, 0x0C, 0x10) plus GLScene's owner at 4. Names follow GLScene's
GLSoundFileObjects/ApplicationFileIO and round 294.

Anonymous TypeInfo: one number per class declaration, one per dynamic array (measured, `.local/wave10/ANONU/tools/
oracle.py`): TOSWSoundSampling `.1`, TOSWSoundFile `.2`, TOSWWAVFile `.3` and its data `.4` (0x512BB4), TOSWMP3File
`.5` and `.6` (0x512CC0), TOSWOGGFile `.7` and `.8` (0x512DCC): the native records, unit OSWSoundFileObjects.

Not revised: TOSWWAVFile.LoadFromStream (0x513284) is the only row of round 294, and source revision v1 requires the
revised layer to keep a row; TOSWWAVFile.CreateCopy (0x51323C, round 203) calls the fork's virtual
TDataFile.CreateCopy (0x4C3DA0), which would need a declared virtual parent method with a placeholder body. So `.4`
stays unowned. Eliminated dependencies: the borrowed views of rounds 96 and 142 (stand-in stream and info classes,
gap arrays) for these bodies. Remaining: the classes' other methods stay in their template rounds. Behavior and
source-edit tests: pending.
