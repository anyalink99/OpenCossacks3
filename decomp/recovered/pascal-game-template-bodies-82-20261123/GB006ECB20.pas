unit GB006ECB20;
interface
type
TI = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: AnsiString;
end;
TL = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TI;
end;
var
  dep_008FA4E0: TL;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_006ECB20(const S: AnsiString): Integer; stdcall;
implementation
function TL.dep_004C9D90: Integer; begin Result := 0; end;
function TL.dep_004C9D70(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_006ECB20(const S: AnsiString): Integer; stdcall;
var I: Integer;
begin
  Result := -1;
  if dep_008FA4E0 <> nil then
    for I := dep_008FA4E0.dep_004C9D90 - 1 downto 0 do
      if dep_0040BE30(dep_008FA4E0.dep_004C9D70(I).F8, S) then begin
        Result := I;
        Exit;
      end;
end;
end.
