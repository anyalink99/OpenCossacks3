unit Scalar0087F134;

interface

uses SysUtils;

type
  TOSWBThorFXView = class
    Reserved4: array[0..27] of Byte;
    FieldGlowSize: Single;
    FieldCoreSize: Single;
    FieldVibrate: Single;
    FieldWildness: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TOSWBThorFXView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'GlowSize') then
    Result := FieldGlowSize
  else if SameText(Name, 'CoreSize') then
    Result := FieldCoreSize
  else if SameText(Name, 'Vibrate') then
    Result := FieldVibrate
  else if SameText(Name, 'Wildness') then
    Result := FieldWildness
  else
    Result := 0;
end;

end.
