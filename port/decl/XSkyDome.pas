unit XSkyDome;
{$I oc3.inc}

{ TXSkyDomeBand of the native unit XSkyDome (unit name from its own class TypeInfo 0x58BCA8, owner decisions Q-META10-1 and
  Q-META11-1), declared by the fourteenth class witness route (class-metadata-witness-14): one colour band of the sky dome. Every own
  field is published in that record; the fields carry the property names with the F prefix and their
  PropTypes. The class is $M- (vmtTypeInfo = nil): the properties themselves and the methods are outside
  this description. }

interface

uses Classes, OSWTexture;

type
  TXSkyDomeBand = class(TObject)
  private
    FStartAngle: Single;                       { 04 }
    FStopAngle: Single;                        { 08 }
    FStartColor: TOSWColor;                    { 0C }
    FStopColor: TOSWColor;                     { 10 }
    FSlices: Integer;                          { 14 }
    FStacks: Integer;                          { 18 }
    FStartAngleUV: Single;                     { 1C }
    FStopAngleUV: Single;                      { 20 }
  end;

implementation

end.
