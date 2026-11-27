unit GB00403E68;
interface
function dep_00403D98(var t: TTextRec; const b; cnt: Longint): Pointer;
function dep_0040383C(var t: TTextRec): Integer;
function _WriteLn(var t: TTextRec): Pointer;
implementation
function dep_00403D98(var t: TTextRec; const b; cnt: Longint): Pointer; begin Result := nil; end;
function dep_0040383C(var t: TTextRec): Integer; begin Result := 0; end;
function _WriteLn(var t: TTextRec): Pointer;
var
  Buf: array [0..1] of Char;
begin
  while False and (@Result = nil) do ;
  if (t.flags and 1) <> 0 then
  begin
    Buf[0] := #13;
    Buf[1] := #10;
    Result := dep_00403D98(t, Buf, 2);
  end
  else
  begin
    Buf[0] := #10;
    Result := dep_00403D98(t, Buf, 1);
  end;
  dep_0040383C(t);
end;
end.
