unit GB008065D8;
interface
type
TW008065D8_0 = class;
TV008065D8 = class;
TW008065D8_0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; P1: Integer);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00896E90(const P0: AnsiString; P1: Byte);
end;
TV008065D8 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Byte;
  Pad1: array[0..2] of Byte;
  F3C: Single;
  procedure sub_008065D8(A: TW008065D8_0);
end;
implementation
procedure TW008065D8_0.dep_008971C4(const P0: AnsiString; P1: Integer);
begin end;
procedure TW008065D8_0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TW008065D8_0.dep_00896E90(const P0: AnsiString; P1: Byte);
begin end;
procedure TV008065D8.sub_008065D8(A: TW008065D8_0);
begin
  if A = nil then Exit;
  A.dep_008971C4('Name', F4);
  A.dep_0089713C('StartShift', FC);
  A.dep_0089713C('EndShift', F10);
  A.dep_0089713C('StartDepth', F14);
  A.dep_0089713C('EndDepth', F18);
  A.dep_0089713C('StartTurnShift', F1C);
  A.dep_0089713C('EndTurnShift', F20);
  A.dep_0089713C('StartTurnDepth', F24);
  A.dep_0089713C('EndTurnDepth', F28);
  A.dep_0089713C('StartAngle', F2C);
  A.dep_0089713C('EndAngle', F30);
  A.dep_0089713C('MaxRandomAngle', F34);
  A.dep_00896E90('Switch', F38);
  A.dep_0089713C('Frequency', F3C);
end;
end.
