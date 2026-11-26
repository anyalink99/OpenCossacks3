//0052D598 218 GB0052D598.TX.sub_0052D598 @TX.sub_0052D598
unit GB0052D598;
interface
type
TSub = packed object
  B: Byte;
  procedure dep_0051B4DC(P: Pointer);
end;
TBase = packed object
  F0, F1: Byte;
  procedure dep_0051B584(B: Byte);
  procedure dep_005290BC;
end;
T25 = packed object(TBase)
  Pad: array[2..$C] of Byte; F0D: TSub; Pad2: array[$E..$17] of Byte; F18: Byte;
end;
T32 = packed object(TBase)
  Pad: array[2..$1A] of Byte; F1B: Integer; F1F: Byte;
end;
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: set of 0..7;
end;
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
end;
TX = class(TObject)
  procedure dep_0052A980(P1, P2: TP; Q: TQ; B: Integer);
  function dep_00529208(var R: T25): Boolean;
  function sub_0052D598(P1, P2, P3, P4: TP): Boolean;
end;
procedure dep_00528FA8;
function dep_00522100: Integer;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer;
implementation
procedure TSub.dep_0051B4DC(P: Pointer); begin end;
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TBase.dep_005290BC; begin end;
procedure TX.dep_0052A980(P1, P2: TP; Q: TQ; B: Integer); begin end;
function TX.dep_00529208(var R: T25): Boolean; begin Result := False; end;
procedure dep_00528FA8; begin end;
function dep_00522100: Integer; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: T25; var Q: T32): Integer; begin Result := 0; end;
function TX.sub_0052D598(P1, P2, P3, P4: TP): Boolean;
var R1: T32; R2: T25; RA: Pointer absolute R1;
begin
  Result := False;
  if (P1 = nil) or (P2 = nil) or (P3 = nil) or (P4 = nil) then Exit;
  if not (2 in P2.F18.F10) then Exit;
  dep_0052A980(P1, P4, P4.F18, 0);
  dep_0052A980(P1, P3, P3.F18, 0);
  dep_0052A980(P1, P2, P2.F18, 1);
  R2.dep_005290BC;
  R2.dep_0051B584(3);
  R2.F1 := 3;
  R2.F0D.dep_0051B4DC(@dep_00528FA8);
  R2.F18 := 1;
  R1.F1B := dep_0052260C(dep_00522100, 'call', R2, R1);
  if dep_00529208(R2) then Result := True;
end;
end.
