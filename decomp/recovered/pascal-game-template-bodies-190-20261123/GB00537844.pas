unit GB00537844;
interface
type
TS64 = set of 0..63;
TS32 = set of 0..31;
TItem = class(TObject)
  F4: Integer;
  F8: TS32;
  FC: Integer;
  F10: Integer;
  Pad0: array[0..$2C-$14-1] of Byte;
  F2C: Integer;
end;
TC00517114 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  constructor dep_005172C4;
  function dep_0089DF30(I: Integer): TItem;
  procedure dep_0089E1B4;
end;
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function V11(A: Integer; S: TS32; C, D: Integer; var E: Integer): Integer; virtual;
end;
T24 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
end;
T28 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
end;
T3C = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: T24;
  F28: T28;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
T38 = class(TObject)
  function dep_0052F550: TV;
  function dep_005303D8(const S: AnsiString; R: Pointer; K: Byte): Boolean;
  function dep_00530440: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: T38;
  F3C: T3C;
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_0051A1E0(Q: T3C; L: TC00517114; V: TV; const A: TS64; B: TS32): Boolean;
  function dep_00519484(Q: T3C; V: TV; I: Integer): Pointer;
  function dep_00535B90: Boolean;
  function sub_00537844: Boolean;
end;
var dep_00537BAC: TS64;
implementation
constructor TC00517114.dep_005172C4; begin end;
function TC00517114.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TC00517114.dep_0089E1B4; begin end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end;
procedure TV.V4; begin end; procedure TV.V5; begin end; procedure TV.V6; begin end; procedure TV.V7; begin end;
procedure TV.V8; begin end; procedure TV.V9; begin end; procedure TV.V10; begin end;
function TV.V11(A: Integer; S: TS32; C, D: Integer; var E: Integer): Integer; begin Result := 0; end;
function T3C.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function T3C.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
function T38.dep_0052F550: TV; begin Result := nil; end;
function T38.dep_005303D8(const S: AnsiString; R: Pointer; K: Byte): Boolean; begin Result := False; end;
function T38.dep_00530440: Boolean; begin Result := False; end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_0051A1E0(Q: T3C; L: TC00517114; V: TV; const A: TS64; B: TS32): Boolean; begin Result := False; end;
function TX.dep_00519484(Q: T3C; V: TV; I: Integer): Pointer; begin Result := nil; end;
function TX.dep_00535B90: Boolean; begin Result := False; end;
function TX.sub_00537844: Boolean;
const
  SInvArg = 'Syntax error: Line: %d, Column: %d: Invalid argument';
  SInvType = 'Syntax error: Line: %d, Column: %d: Invalid type';
label Done;
var RA: Boolean absolute Result; S: AnsiString; L: TC00517114; I: Integer; Kind: record V: Byte; end;
  R: Pointer; O: TItem;
begin
  Result := False;
  L := TC00517114.dep_005172C4;
  R := nil;
  Kind.V := 0;
  S := '';
  if F3C.dep_00519134(4) then Kind.V := 1
  else if F3C.dep_00519134(5) then Kind.V := 2
  else if F3C.dep_00519134(6) then Kind.V := 3
  else if F3C.dep_00519134(7) then Kind.V := 4
  else goto Done;
  if not (F3C.dep_00517DB4(5) or F3C.dep_00517DB4(7) or F3C.dep_00517DB4(8) or F3C.dep_00517DB4(9) or
    F3C.dep_00517DB4(10) or F3C.dep_00517DB4(11) or F3C.dep_00517DB4(12) or F3C.dep_00517DB4(13) or
    F3C.dep_00517DB4(16) or F3C.dep_00517DB4(17) or F3C.dep_00517DB4(23) or F3C.dep_00517DB4(24) or
    F3C.dep_00517DB4(25) or F3C.dep_00517DB4(26)) then goto Done;
  S := F3C.F24.F8;
  with F3C do begin
  if not (Kind.V in [3, 4]) then begin
    if dep_00517DB4(14) and not Self.F3C.dep_00517DB4(15) then begin
      if not dep_0051A1E0(F3C, L, F38.dep_0052F550, dep_00537BAC, []) then begin
        V0(SInvArg, 0, 0);
        goto Done;
      end;
      if not F3C.dep_00517DB4(15) then begin
        V0('Syntax error: Line: %d, Column: %d: '')'' expected', 0, 0);
        goto Done;
      end;
    end;
    if Kind.V = 1 then begin
      if not F3C.dep_00517DB4(18) then begin
        V0(SInvType, 0, 0);
        goto Done;
      end;
      R := dep_00519484(F3C, F38.dep_0052F550, 0);
      if R = nil then begin
        V0(SInvType, 0, 0);
        goto Done;
      end;
    end else
      R := nil;
  end;
  end;
  if not F38.dep_005303D8(S, R, Kind.V) then goto Done;
  Result := True;
  for I := 0 to L.FC - 1 do begin
    O := L.dep_0089DF30(I);
    Result := F38.dep_0052F550.V11(O.F4, O.F8 + [5], O.FC, O.F10, O.F2C) <> 0;
    if not Result then begin
      V0(SInvArg, 0, 0);
      Break;
    end;
  end;
  if not Result then goto Done;
  Result := False;
  if not F3C.dep_00517DB4(19) then goto Done;
  if F3C.F28.F20 <> 26 then begin
    V0('Syntax error: Line: %d, Column: %d: ''begin'' expected', 0, 0);
    goto Done;
  end;
  Result := dep_00535B90;
  if Result then Result := F38.dep_00530440;
Done:
  L.dep_0089E1B4;
end;
end.
