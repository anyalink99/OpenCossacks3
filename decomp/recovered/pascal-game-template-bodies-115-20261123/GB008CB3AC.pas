unit GB008CB3AC;
interface
type
TXBreakpoints = array of Integer;
TC008625E4 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TXBreakpoints;
end;
TD = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
end;
TX = class(TObject)
  Pad0: array[0..$3B0-5] of Byte;
  F3B0: Pointer;
  function dep_008CB514: Boolean;
  function dep_008CB2E4(P: Integer): Boolean;
  procedure sub_008CB3AC(P: Integer; Add: Boolean);
end;
function dep_0051B760(P: Pointer): Pointer;
function dep_0051D710(P: Pointer): TD;
implementation
function TX.dep_008CB514: Boolean; begin Result := False; end;
function dep_0051B760(P: Pointer): Pointer; begin Result := nil; end;
function dep_0051D710(P: Pointer): TD; begin Result := nil; end;
function TX.dep_008CB2E4(P: Integer): Boolean; begin Result := False; end;
procedure TX.sub_008CB3AC(P: Integer; Add: Boolean);
var A: TXBreakpoints; I: Integer; AA: Boolean absolute Add;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  if dep_008CB514 then Exit;
  if not (dep_0051D710(dep_0051B760(F3B0)).F60 is TC008625E4) then Exit;
  A := TC008625E4(dep_0051D710(dep_0051B760(F3B0)).F60).F28;
  if Add then
  begin
    if dep_008CB2E4(P) then Exit;
    SetLength(A, High(A) + 2);
    A[High(A)] := P;
  end
  else
    for I := High(A) downto 0 do
      if A[I] = P then
      begin
        A[I] := A[High(A)];
        SetLength(A, High(A));
        Break;
      end;
  TC008625E4(dep_0051D710(dep_0051B760(F3B0)).F60).F28 := A;
end;
end.
