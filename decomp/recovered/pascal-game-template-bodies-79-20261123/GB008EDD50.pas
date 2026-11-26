unit GB008EDD50;
interface
type
TC00487898 = class(TObject) end;
TQ = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TOb = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Pointer;
  function dep_0042E9E4: Integer;
  function dep_0042E9B8(I: Integer): TObject;
end;
TL = class(TObject)
  function dep_00452C64: Integer;
  function dep_00452C4C(I: Integer): TOb;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$330-$4-1] of Byte;
  F330: TL;
  function sub_008EDD50(const S: AnsiString): TObject;
end;
{$A8}
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TOb.dep_0042E9E4: Integer; begin end;
function TOb.dep_0042E9B8(I: Integer): TObject; begin end;
function TL.dep_00452C64: Integer; begin end;
function TL.dep_00452C4C(I: Integer): TOb; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin end;
function TX.sub_008EDD50(const S: AnsiString): TObject;
var I, J: Integer; O, C: TOb;
begin
  for I := F330.dep_00452C64 - 1 downto 0 do
  begin
    O := F330.dep_00452C4C(I);
    if (O.FC <> nil) and (TObject(O.FC) is TC00487898) then C := TOb(O.FC) else C := O;
    for J := C.dep_0042E9E4 - 1 downto 0 do
      if (C.dep_0042E9B8(J) is TC00487898) and dep_0040BE30(TQ(C.dep_0042E9B8(J)).F8, S) then
      begin
        Result := C.dep_0042E9B8(J);
        Exit;
      end;
  end;
  Result := nil;
end;
end.
