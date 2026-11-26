//0072FACC 154 GB0072FACC.TX.sub_0072FACC @TX.sub_0072FACC
unit GB0072FACC;
interface
type
TRec = record S: AnsiString; X: Integer; end;
TI = class(TObject)
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  F0C: Single;
  F10: Integer;
  F14: array[0..3] of TRec;
  procedure sub_0072FACC(P: TI);
end;
function dep_005768DC(I: Byte): AnsiString;
implementation
function TI.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TI.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function dep_005768DC(I: Byte): AnsiString; begin end;
procedure TX.sub_0072FACC(P: TI);
var I: Byte;
begin
  if P = nil then Exit;
  F0C := P.dep_00896B1C('Frequency', 0);
  for I := 0 to 3 do
    F14[I].S := P.dep_00896BAC(dep_005768DC(I) + 'tilename', '');
end;
end.
