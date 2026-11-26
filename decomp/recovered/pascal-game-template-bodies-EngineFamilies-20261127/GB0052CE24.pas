//0052CE24 278 GB0052CE24.TX.sub_0052CE24 @TX.sub_0052CE24
unit GB0052CE24;
interface
type
TBase = packed object
  F0, F1: Byte;
  procedure dep_0051B584(B: Byte);
  procedure dep_005290BC;
end;
T25 = packed object(TBase)
  Pad: array[2..$13] of Byte; F14: Integer; F18: Byte;
end;
T32 = packed object(TBase)
  Pad: array[2..$1A] of Byte; F1B: Integer; F1F: Byte;
end;
TX = class(TObject)
  function dep_0052C838(P1, P2, P3: TObject): Boolean;
  function dep_0052CF54(P1, P3, P2: TObject; P4: Integer): Boolean;
  function dep_00529208(var R: T25): Boolean;
  function sub_0052CE24(P1, P2, P3: TObject; P4: Integer): Boolean;
end;
function dep_0051F21C(P: TObject): Boolean;
function dep_0051F1E8(P: TObject): Boolean;
function dep_0051F4D4(P: TObject): Boolean;
function dep_00522100: Integer;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer;
implementation
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TBase.dep_005290BC; begin end;
function TX.dep_0052C838(P1, P2, P3: TObject): Boolean; begin Result := False; end;
function TX.dep_0052CF54(P1, P3, P2: TObject; P4: Integer): Boolean; begin Result := False; end;
function dep_0051F1E8(P: TObject): Boolean; begin Result := False; end;
function dep_0051F4D4(P: TObject): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
function dep_0051F21C(P: TObject): Boolean; begin Result := False; end;
function dep_00522100: Integer; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer; begin Result := 0; end;
function TX.sub_0052CE24(P1, P2, P3: TObject; P4: Integer): Boolean;
var R1: T32; R2: T25; RA: Pointer absolute R1;
begin
  Result := False;
  if P4 = 0 then Exit;
  if dep_0051F21C(P2) and not dep_0051F21C(P3) then begin
    if not dep_0052CF54(P1, P3, P2, P4) then Exit;
  end else begin
    if not dep_0052C838(P1, P2, P3) then Exit;
    R2.dep_005290BC;
    R2.dep_0051B584(3);
    R2.F1 := 3;
    R2.F14 := P4;
    R2.F18 := 2;
    R1.dep_0051B584(0);
    R1.F1F := 7;
    if (dep_0051F1E8(P2) or dep_0051F1E8(P3)) and not dep_0051F4D4(P2) and not dep_0051F4D4(P3) then
      R1.F1B := dep_0052260C(dep_00522100, 'jle', R2, R1)
    else
      R1.F1B := dep_0052260C(dep_00522100, 'jbe', R2, R1);
    if not dep_00529208(R2) then Exit;
  end;
  Result := True;
end;
end.
