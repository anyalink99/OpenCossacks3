unit GB0051D900;
interface
type
TIt = class(TObject)
  procedure w0; virtual;
  procedure w1; virtual;
  function V8: Integer; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  function V14(A: Integer): Boolean; virtual;
  procedure w6; virtual;
  procedure w7; virtual;
  procedure V20; virtual;
end;
TS = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: set of 0..7;
  Pad1: array[0..$30-$11-1] of Byte;
  F30: Integer;
  Pad2: array[0..$60-$34-1] of Byte;
  F60: Byte;
  procedure dep_0051F950;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TIt;
  procedure sub_0051D900;
end;
function dep_00518410(B: Byte): Integer;
implementation
procedure TIt.w0; begin end;
procedure TIt.w1; begin end;
function TIt.V8: Integer; begin Result := 0; end;
procedure TIt.w3; begin end;
procedure TIt.w4; begin end;
function TIt.V14(A: Integer): Boolean; begin Result := False; end;
procedure TIt.w6; begin end;
procedure TIt.w7; begin end;
procedure TIt.V20; begin end;
procedure TS.dep_0051F950; begin end;
function TS.dep_0051F980: Integer; begin Result := 0; end;
function TS.dep_0051F958(I: Integer): TIt; begin Result := nil; end;
function dep_00518410(B: Byte): Integer; begin Result := 0; end;
procedure TS.sub_0051D900;
var I, L: Integer;
begin
  if not (2 in F10) then begin
    dep_0051F950;
    F30 := 0;
    for I := 0 to dep_0051F980 - 1 do begin
      dep_0051F958(I).V20;
      if dep_0051F958(I).V14(F30) then ;
      F30 := F30 + dep_0051F958(I).V8;
    end;
    L := dep_00518410(F60);
    F30 := (F30 + L - 1) and (0 - L);
  end;
end;
end.
