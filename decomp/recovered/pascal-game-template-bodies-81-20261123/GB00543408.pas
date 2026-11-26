unit GB00543408;
//SYM TX.sub_00543408
//SIZE 125
interface
type
TI = class(TObject) Pad0: array[0..$10-5] of Byte; F10: AnsiString; end;
TL = class(TObject) function dep_004F0BE4(I: Integer): TI; end;
TF = class(TObject) Pad0: array[0..$34-5] of Byte; F34: TL; end;
TX = class(TObject)
  F4: TF;
  function sub_00543408(S: AnsiString): Integer;
end;
function dep_00425DDC(P: Pointer): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_004F0BE4(I: Integer): TI; begin Result := nil; end;
function dep_00425DDC(P: Pointer): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00543408(S: AnsiString): Integer;
var L: TL;
begin
  L := F4.F34;
  for Result := 0 to dep_00425DDC(L) - 1 do begin
    if dep_0040BE30(L.dep_004F0BE4(Result).F10, S) then
      Exit;
  end;
  Result := Result; Result := Result; Result := Result; Result := Result;
  Result := -1;
end;
end.
