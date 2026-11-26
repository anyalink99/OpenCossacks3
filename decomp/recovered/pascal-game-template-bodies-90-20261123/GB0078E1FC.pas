unit GB0078E1FC;
interface
type
TArr = array[0..1000] of TObject;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TV = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TX = class(TObject)
  Pad: array[0..$17-4] of Byte;
  F18: TL;
  F1C: TV;
  procedure sub_0078E1FC;
end;
procedure dep_0078D890(O: TObject; const S: AnsiString);
procedure dep_00412B18(var Obj);
implementation
procedure dep_0078D890(O: TObject; const S: AnsiString); begin end;
procedure dep_00412B18(var Obj); begin end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end;
function TV.V3(I: Integer): AnsiString; begin end;
procedure TV.V4; begin end;
function TV.V5: Integer; begin Result := 0; end;
procedure TX.sub_0078E1FC;
var I: Integer;
begin
  if (F1C <> nil) and (F18.FC = F1C.V5) then
    for I := 0 to F18.FC - 1 do
      if F1C.V3(I) <> '' then
        dep_0078D890(F18.F8^[I], F1C.V3(I));
  if F1C <> nil then
    dep_00412B18(F1C);
end;
end.
