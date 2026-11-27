unit GB0051A538;
//SYM TX.sub_0051A538
interface
type
TH = class(TObject) Pad: array[4..$7] of Byte; F8: AnsiString; end;
TQ = class(TObject) F4: AnsiString;
  procedure dep_00520864(const V: Variant); end;
TD = class(TObject)
  Pad: array[4..$23] of Byte; F24: TH;
  constructor dep_00517364;
  procedure dep_00517400(const N: AnsiString);
  procedure dep_00517C98;
  function dep_00517DB4(K: Byte): Boolean;
end;
TDC = class of TD;
TX = class(TObject)
  function dep_00519638(O: TD; X: TX; var P: Pointer; var V: Variant): Boolean;
  function sub_0051A538(const N: AnsiString; Q: TQ): Boolean;
end;
var dep_0051879C: TDC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
procedure TQ.dep_00520864(const V: Variant); begin end;
constructor TD.dep_00517364; begin end;
procedure TD.dep_00517400(const N: AnsiString); begin end;
procedure TD.dep_00517C98; begin end;
function TD.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TX.dep_00519638(O: TD; X: TX; var P: Pointer; var V: Variant): Boolean; begin Result := False; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0051A538(const N: AnsiString; Q: TQ): Boolean;
var S: AnsiString; P: Pointer; V: Variant; O: TD;
begin
  Result := False;
  if Q <> nil then
  begin
    O := dep_0051879C.dep_00517364;
    O := O;
    Self := Self;
    O.dep_00517400(N);
    O.dep_00517C98;
    if O.dep_00517DB4(5) then
    begin
      S := O.F24.F8;
      if dep_0040BE30(S, Q.F4) then
        if O.dep_00517DB4(8) then
          if dep_00519638(O, Self, P, V) then
          begin
            Q.dep_00520864(V);
            Result := True;
          end;
    end;
    O.Free;
  end;
end;
end.
