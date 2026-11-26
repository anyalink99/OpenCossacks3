unit GB00572480;
{$G+}
interface
uses GC00572480;
type
TX = class(TObject)
  Pad0: array[0..$328-5] of Byte;
  F328: Boolean;
  Pad1: array[0..$32C-$329-1] of Byte;
  F32C: Integer;
  F330: Integer;
  F334: Boolean;
  F335: Boolean;
  function dep_00572560(P: Integer): Boolean;
  function dep_0057230C(P: Integer): Boolean;
  function sub_00572480(P: Integer): Boolean;
end;
implementation
function TX.dep_00572560(P: Integer): Boolean; begin Result := False; end;
function TX.dep_0057230C(P: Integer): Boolean; begin Result := False; end;
function TX.sub_00572480(P: Integer): Boolean;
begin
  if P = 0 then begin
    Result := False;
    Exit;
  end;
  if not dep_00572560(P) then
    Result := True
  else if not F328 then begin
    dep_00903510(P);
    Result := True;
  end else if not dep_0057230C(F32C) then
    Result := False
  else if not dep_0057230C(F330) then
    Result := False
  else begin
    dep_00903530(P, 2, @F32C);
    dep_00903510(P);
    Result := True;
    F335 := False;
  end;
end;
end.
