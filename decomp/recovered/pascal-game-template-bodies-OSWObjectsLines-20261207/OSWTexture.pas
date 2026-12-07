unit OSWTexture;

{ OSWObjectsLines revision companion (wave 14 ANON17): TOSWColor of the native unit OSWTexture (the OSW fork of
  GLScene's GLTexture; VMT 0x4E6CF0, InstanceSize $2C, TypeInfo 0x4E6D14 names OSWTexture), the type of the lines' colour fields and
  of the line node's FColor. Fields: class-metadata-witness-5's (accepted; names of GLScene's TGLColor, same offsets:
  FColor +18 after TOSWUpdateAbleObject's fields, FPDefaultColor +28). GLScene's Color read side, and AsAddress
  0x4E9BEC as round 236's boundary (dep_<VA>). Other classes, members and methods are outside this description. }

interface

uses Classes, OSWVectorTypes, OSWMisc;

type
  TOSWColor = class(TOSWUpdateAbleObject)
  private
    FColor: TVector;
    FPDefaultColor: PVector;
  public
    function dep_004E9BEC: Pointer;                              { AsAddress }
    property Color: TVector read FColor;
  end;

implementation

function TOSWColor.dep_004E9BEC: Pointer; begin Result := nil; end;

end.
