unit GB005304F8;
interface
type
TL = class(TObject)
  function dep_0089DD90(Item: Pointer): Integer;
end;
TH = class(TObject)
  Pad: array[4..7] of Byte;
  F8: TL;
end;
TZ = class(TObject)
  Pad: array[4..$17] of Byte;
  F18: Integer;
  function dep_0051F270: Boolean;
end;
TY = class(TObject)
  Pad: array[4..7] of Byte;
  F8: Integer;
  Pad1: array[$C..$10] of Byte;
  F11: Byte;
  procedure V0; virtual;
  function V1: Pointer; virtual;
end;
TQ = class(TObject)
  constructor dep_0052F388(A: TY; B: Pointer);
  function dep_0052F42C: Pointer;
end;
TQC = class of TQ;
TW = class(TObject)
  function dep_0051FCC8(const S: AnsiString): TZ;
end;
TX = class(TObject)
  Pad: array[4..$1F] of Byte;
  F20: Pointer;
  procedure V0(const S: AnsiString; A, B: Integer); virtual;
  function dep_0052F5A8: Boolean;
  function dep_0052F588: TH;
  function dep_0052F550: TW;
  function dep_005308F0(P: TZ): Boolean;
  function sub_005304F8(P2: TY; P3: TZ): Boolean;
end;
var dep_0052F08C: TQC;
implementation
function TL.dep_0089DD90(Item: Pointer): Integer; begin Result := 0; end;
function TZ.dep_0051F270: Boolean; begin Result := False; end;
procedure TY.V0; begin end;
function TY.V1: Pointer; begin Result := nil; end;
constructor TQ.dep_0052F388(A: TY; B: Pointer); begin end;
function TQ.dep_0052F42C: Pointer; begin Result := nil; end;
function TW.dep_0051FCC8(const S: AnsiString): TZ; begin Result := nil; end;
procedure TX.V0(const S: AnsiString; A, B: Integer); begin end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F588: TH; begin Result := nil; end;
function TX.dep_0052F550: TW; begin Result := nil; end;
function TX.dep_005308F0(P: TZ): Boolean; begin Result := False; end;
function TX.sub_005304F8(P2: TY; P3: TZ): Boolean;
const SInternal = 'Internal error: Line: %d, Column: %d: Unknown error category';
var Q: TQ;
begin
  Result := False;
  if dep_0052F5A8 then
  begin
    if P2 = nil then
    begin
      V0(SInternal, 0, 0);
      Exit;
    end;
    Q := dep_0052F08C.dep_0052F388(P2, F20);
    Q := Q;
    if Q = nil then
    begin
      V0(SInternal, 0, 0);
      Exit;
    end;
    dep_0052F588.F8.dep_0089DD90(Q);
    F20 := Q.dep_0052F42C;
    if (P2.V1 = nil) and ((P2.F11 and 8) <> 0) then
    begin
      if not P3.dep_0051F270 then
        P3 := dep_0052F550.dep_0051FCC8('self');
      Q := TQ(P3);
      if TZ(Q).F18 <> P2.F8 then
      begin
        V0('Syntax error: Line: %d, Column: %d: Invalid self', 0, 0);
        Exit;
      end;
      if not dep_005308F0(TZ(Q)) then Exit;
    end;
    Result := True;
  end;
end;
end.
