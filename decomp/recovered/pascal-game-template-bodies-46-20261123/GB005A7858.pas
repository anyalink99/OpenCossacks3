unit GB005A7858;
interface
type
TW005A7858_0 = class;
TV005A7858 = class;
TW005A7858_0 = class(TObject)
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
end;
TV005A7858 = class(TObject)
  Pad0: array[0..611] of Byte;
  F268: AnsiString;
  F26C: AnsiString;
  Pad1: array[0..7] of Byte;
  F278: Integer;
  F27C: Byte;
  Pad2: array[0..2] of Byte;
  F280: Integer;
  F284: AnsiString;
  procedure dep_0086C5E4(P0: TObject);
  procedure sub_005A7858(A: TW005A7858_0; B: Integer);
end;
procedure dep_004055E8(var P0; P1: Byte);
implementation
procedure TW005A7858_0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW005A7858_0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TV005A7858.dep_0086C5E4(P0: TObject);
begin end;
procedure dep_004055E8(var P0; P1: Byte);
begin end;
procedure TV005A7858.sub_005A7858(A: TW005A7858_0; B: Integer);
var L4: AnsiString;
begin
  if A = nil then Exit;
  A.dep_008970B0('SelStart', F278);
  dep_004055E8(L4, F27C);
  A.dep_008971C4('EditChar', L4);
  A.dep_008970B0('MaxLength', F280);
  A.dep_008971C4('EditFilter', F284);
  A.dep_008971C4('NormalMat', F268);
  A.dep_008971C4('HoverMat', F26C);
  dep_0086C5E4(A);
end;
end.
