unit OSWGraphicsFormats;
{$I oc3.inc}

{ Classes of the native unit OSWGraphicsFormats (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, Graphics;

type
  TOSWGraphicFormats = class(TCollection);

type
  { Sixth route (class-metadata-witness-6): one registered graphic file format. FGraphicClass is evidenced by the
    OSWGraphicsFormats unit routines that register (0x4E64FC) and look up (0x4E6450) a format, FExtension and
    FDescription by the native InitTable (two Strings at $10 and $14); the registration routine passes the three
    values on to TPicture.RegisterFileFormat(Extension, Description, GraphicClass), whose parameter names the fields
    take. }
  TOSWGraphicFormatItem = class(TCollectionItem)
  private
    FGraphicClass: TGraphicClass;
    FExtension: String;
    FDescription: String;
  end;

implementation

end.
