unit Scalar0087EC88;

interface

uses SysUtils;

type
  TOSWBThorFXView = class
    Reserved4: array[0..27] of Byte;
    FieldGlowSize: Single;
    FieldCoreSize: Single;
    FieldVibrate: Single;
    FieldWildness: Single;
    procedure WriteScalar(const Name: AnsiString; Value: Single);
  end;

implementation

procedure TOSWBThorFXView.WriteScalar(const Name: AnsiString; Value: Single);
begin
  if SameText(Name, 'GlowSize') then
    FieldGlowSize := Value
  else if SameText(Name, 'CoreSize') then
    FieldCoreSize := Value
  else if SameText(Name, 'Vibrate') then
    FieldVibrate := Value
  else if SameText(Name, 'Wildness') then
    FieldWildness := Value;
end;

end.
