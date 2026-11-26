unit GB00795EDC;
interface
type
TQ = class(TObject)
  function dep_00870B20(const S: AnsiString): Integer;
end;
TX = class(TObject)
  Pad: array[0..$AC-5] of Byte;
  FAC: TQ;
  FB0: Integer;
  FB4: AnsiString;
  procedure sub_00795EDC(const S: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TQ.dep_00870B20(const S: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_00795EDC(const S: AnsiString);
var O: TQ;
begin
  if not dep_0040BE30(FB4, S) then begin
    FB4 := S;
    O := FAC;
    if O <> nil then FB0 := O.dep_00870B20(FB4)
    else FB0 := 0;
  end;
end;
end.
