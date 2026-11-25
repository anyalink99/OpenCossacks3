unit Scalar006D3DD8;

interface

uses SysUtils;

type
  TXSecMaterialEffectView = class
    Reserved4: array[0..87] of Byte;
    FieldAlphaChannel: Single;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TXSecMaterialEffectView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'AlphaChannel') then
    Result := FieldAlphaChannel
  else
    Result := 0;
end;

end.
