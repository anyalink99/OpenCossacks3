unit GB008CB2E4;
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
  function sub_008CB2E4(P: Integer): Boolean;
end;
function dep_0051B760(P: Pointer): Pointer;
function dep_0051D710(P: Pointer): TD;
implementation
function TX.dep_008CB514: Boolean; begin Result := False; end;
function dep_0051B760(P: Pointer): Pointer; begin Result := nil; end;
function dep_0051D710(P: Pointer): TD; begin Result := nil; end;
function TX.sub_008CB2E4(P: Integer): Boolean;
var A: TXBreakpoints; I: Integer;
begin
  A := nil;
  Result := False;
  if not dep_008CB514 then
    if dep_0051D710(dep_0051B760(F3B0)).F60 is TC008625E4 then begin
      A := TC008625E4(dep_0051D710(dep_0051B760(F3B0)).F60).F28;
      for I := High(A) downto 0 do
        if A[I] = P then begin
          P := P;
          Result := True;
          Break;
        end;
    end;
end;
end.
