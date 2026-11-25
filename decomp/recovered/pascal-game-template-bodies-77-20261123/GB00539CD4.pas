unit GB00539CD4;
interface
type
TQ = class(TObject) Pad0: array[0..39] of Byte; F2C: Byte; end;
TX = class(TObject) Pad0: array[0..19] of Byte; F18: TQ; end;
TK = class(TObject) Pad0: array[0..15] of Byte; F14: Byte; Pad1: array[0..10] of Byte; F20: Byte; end;
TB = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TK;
  procedure dep_00517C98;
end;
TS = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TX;
  function dep_00531628(A, B: TX): Boolean;
  function dep_00531938(A, B: TX): Boolean;
  function dep_0053281C(A, B: TX): Boolean;
  function dep_005329C4(A, B: TX): Boolean;
end;
TV00539CD4 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TS;
  F3C: TB;
  procedure V0(const S: AnsiString; X, Y: Integer); virtual;
  function dep_00539E40(var P: TX): Boolean;
  function sub_00539CD4(var P: TX): Boolean;
end;
function dep_0051F270(X: TX): Boolean;
implementation
procedure TB.dep_00517C98; begin end;
function TS.dep_00531628(A, B: TX): Boolean; begin Result := False; end;
function TS.dep_00531938(A, B: TX): Boolean; begin Result := False; end;
function TS.dep_0053281C(A, B: TX): Boolean; begin Result := False; end;
function TS.dep_005329C4(A, B: TX): Boolean; begin Result := False; end;
procedure TV00539CD4.V0(const S: AnsiString; X, Y: Integer); begin end;
function TV00539CD4.dep_00539E40(var P: TX): Boolean; begin Result := False; end;
function dep_0051F270(X: TX): Boolean; begin Result := False; end;
function TV00539CD4.sub_00539CD4(var P: TX): Boolean;
var
  A, Bb: Byte;
  L: TX;
begin
  Result := dep_00539E40(L);
  with F3C.F28 do begin A := F14; Bb := F20; end;
  while Result and ((A in [25..26]) or ((Bb in [30..31]) and dep_0051F270(L) and (L.F18.F2C = 2))) do
  begin
    F3C.dep_00517C98;
    Result := dep_00539E40(P);
    if not Result then Break;
    if not dep_0051F270(P) then
    begin
      V0('Syntax error: Line: %d, Column: %d: Invalid expression', 0, 0);
      Exit;
    end;
    case A of
      25: Result := F38.dep_00531628(L, P);
      26: Result := F38.dep_00531938(L, P);
    else
      case Bb of
        30: Result := F38.dep_0053281C(L, P);
        31: Result := F38.dep_005329C4(L, P);
      end;
    end;
    L := F38.F28;
    with F3C.F28 do begin A := F14; Bb := F20; end;
  end;
  P := L;
end;
end.
