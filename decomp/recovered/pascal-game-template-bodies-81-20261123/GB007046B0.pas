unit GB007046B0;
//SYM TX.sub_007046B0
//SIZE 135
interface
type
TOb = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Integer; end;
TM = class(TObject) function dep_0070E9FC(const S: AnsiString): TOb; end;
TL = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; end;
TX = class(TObject)
  Pad0: array[0..$27C-5] of Byte;
  F27C: TL;
  procedure dep_007046A8(I: Integer; V: Integer);
  function sub_007046B0(I: Integer; S: AnsiString): Boolean;
end;
function dep_00705944: TM;
implementation
function TM.dep_0070E9FC(const S: AnsiString): TOb; begin Result := nil; end;
procedure TX.dep_007046A8(I: Integer; V: Integer); begin end;
function dep_00705944: TM; begin Result := nil; end;
function TX.sub_007046B0(I: Integer; S: AnsiString): Boolean;
var O: TOb;
begin
  if (I >= 0) and (I < F27C.F8) then begin
    if S <> '' then
      O := dep_00705944.dep_0070E9FC(S)
    else
      O := nil;
    if O <> nil then begin
      dep_007046A8(I, O.F14);
      Result := True;
    end else
      Result := False;
  end else
    Result := False;
end;
end.
