unit GB00611920;
interface
type
TS = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TD00517364 = class(TObject)
  Pad: array[0..$23-4] of Byte;
  F24: TS;
  constructor dep_00517364;
  procedure dep_00517400(P: Pointer);
  procedure dep_00517C98;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TD00517364C = class of TD00517364;
TM = class(TObject)
  function dep_0070E9FC(const S: AnsiString): Pointer;
end;
var dep_0051879C: TD00517364C;
function dep_00705944: TM;
function sub_00611920(P: Pointer): Boolean; stdcall;
implementation
constructor TD00517364.dep_00517364; begin end;
procedure TD00517364.dep_00517400(P: Pointer); begin end;
procedure TD00517364.dep_00517C98; begin end;
function TD00517364.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function TD00517364.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
function TM.dep_0070E9FC(const S: AnsiString): Pointer; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_00611920(P: Pointer): Boolean; stdcall;
var R: TD00517364; S: AnsiString;
begin
  R := dep_0051879C.dep_00517364;
  R.dep_00517400(P);
  R.dep_00517C98;
  if (R.dep_00519134(4) or R.dep_00519134(5)) and R.dep_00517DB4(5) then
    S := R.F24.F8
  else
    S := '';
  Result := (S <> '') and (dep_00705944.dep_0070E9FC(S) <> nil);
  R.Free;
end;
end.
