unit GB005323E8;
interface
type
TR30 = record A, B: Integer; end;
TQ = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10(P: TQ): Boolean; virtual;
end;
TL = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: TR30;
  function dep_0051F4A8: Boolean;
  function dep_0051F1E8: Boolean;
  function dep_0051F21C: Boolean;
end;
TG = class(TObject)
  function dep_00529B7C(A, B: Integer; P: TL): Boolean;
  function dep_0052C4B0(A, B: Integer; P: TL): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TG;
  F24: Integer;
  F28: Integer;
  procedure Err(const S: AnsiString; A: Pointer = nil; B: Integer = 0); virtual;
  function dep_0052F5A8: Boolean;
  function dep_00530E14(const V: Variant; A: Integer): Integer;
  function dep_00530D0C(A, B: Integer): Boolean;
  function dep_0052F560: Integer;
  function sub_005323E8(P1, P2: TL): Boolean;
end;
function dep_0041A80C(const R: TR30): Integer;
function dep_0043A1F4(A, B: Integer): Integer;
function dep_0051F668(A: Integer; B: Boolean; C: Byte): Integer;
implementation
procedure TQ.V0; begin end; procedure TQ.V1; begin end;
function TQ.V2: Integer; begin Result := 0; end;
procedure TQ.V3; begin end; procedure TQ.V4; begin end; procedure TQ.V5; begin end; procedure TQ.V6; begin end;
procedure TQ.V7; begin end; procedure TQ.V8; begin end; procedure TQ.V9; begin end;
function TQ.V10(P: TQ): Boolean; begin Result := False; end;
function TL.dep_0051F4A8: Boolean; begin Result := False; end;
function TL.dep_0051F1E8: Boolean; begin Result := False; end;
function TL.dep_0051F21C: Boolean; begin Result := False; end;
function TG.dep_00529B7C(A, B: Integer; P: TL): Boolean; begin Result := False; end;
function TG.dep_0052C4B0(A, B: Integer; P: TL): Boolean; begin Result := False; end;
procedure TX.Err(const S: AnsiString; A: Pointer = nil; B: Integer = 0); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530E14(const V: Variant; A: Integer): Integer; begin Result := 0; end;
function TX.dep_00530D0C(A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function dep_0041A80C(const R: TR30): Integer; begin Result := 0; end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
function dep_0051F668(A: Integer; B: Boolean; C: Byte): Integer; begin Result := 0; end;
function TX.sub_005323E8(P1, P2: TL): Boolean;
var L8: Integer;
begin
  Result := False;
  if not dep_0052F5A8 then Exit;
  if not (P1.dep_0051F4A8 and P2.dep_0051F4A8 and P1.F18.V10(P2.F18)) then
  begin
    Err('Syntax error: Line: %d, Column: %d: Invalid type');
    Exit;
  end;
  L8 := dep_0051F668(dep_0043A1F4(P1.F18.V2, P2.F18.V2), P1.dep_0051F1E8 or P2.dep_0051F1E8, 2);
  if P1.dep_0051F21C and (dep_0041A80C(P1.F30) = 0) then
  begin
    F28 := dep_00530E14(0, L8);
    Result := F28 <> 0;
    Exit;
  end;
  if P1.dep_0051F21C and P2.dep_0051F21C then
  begin
    F28 := dep_00530E14(dep_0041A80C(P1.F30) shr dep_0041A80C(P2.F30), L8);
    Result := F28 <> 0;
    Exit;
  end;
  if not (dep_00530D0C(L8, 0) and F20.dep_00529B7C(dep_0052F560, F28, P1) and F20.dep_0052C4B0(dep_0052F560, F28, P2)) then Exit;
  Result := True;
end;
end.
