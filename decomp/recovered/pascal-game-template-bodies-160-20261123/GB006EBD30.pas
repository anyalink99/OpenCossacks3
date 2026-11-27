unit GB006EBD30;
interface
type
TItem = class(TObject)
  Pad: array[0..$2C-5] of Byte;
  F2C: string;
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
  procedure dep_0089E128(I: Integer);
end;
TF8 = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: TL;
end;
TG = class(TObject)
  Pad: array[0..$F8-5] of Byte;
  FF8: TF8;
end;
var
  dep_008FA4DC: TG;
procedure sub_006EBD30(const S: string); stdcall;
implementation
function TL.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_0089E128(I: Integer); begin end;
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
procedure sub_006EBD30(const S: string); stdcall;
var
  I: Integer;
begin
  if dep_008FA4DC <> nil then
    for I := dep_008FA4DC.FF8.F48.FC - 1 downto 0 do
      if (S = '') or dep_0040BE30(dep_008FA4DC.FF8.F48.dep_0089DF30(I).F2C, S) then
        dep_008FA4DC.FF8.F48.dep_0089E128(I);
end;
end.
