unit GB007A2E80;
interface
type
TR12 = record A, B, C: Integer; end;
TR16 = record A, B, C, D: Integer; end;
TSt = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function Write(const Buf; Count: Integer): Integer; virtual;
  procedure dep_00846A88(const S: AnsiString);
end;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
end;
TF38 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TR16;
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20: AnsiString;
  F24: TL;
  F28: Byte;
  Pad1: array[0..2] of Byte;
  F2C, F30, F34: AnsiString;
  F38: TF38;
  F3C, F40, F44, F48, F4C: Integer;
  F50: Byte;
  Pad2: array[0..2] of Byte;
  F54: Integer;
  F58, F59, F5A, F5B, F5C, F5D: Byte;
  Pad3: array[0..1] of Byte;
  F60, F64: Integer;
  F68, F69: Byte;
  Pad4: array[0..1] of Byte;
  F6C, F70, F74: Integer;
  F78: TR12;
  F84: Integer;
  F88: TR12;
  F94: Integer;
  procedure dep_007A2734(S: TSt);
  procedure sub_007A2E80(S: TSt);
end;
implementation
procedure TSt.V0; begin end;
procedure TSt.V1; begin end;
procedure TSt.V2; begin end;
procedure TSt.V3; begin end;
function TSt.Write(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TSt.dep_00846A88(const S: AnsiString); begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
function TL.Get(I: Integer): AnsiString; begin end;
procedure TL.V4; begin end;
function TL.GetCount: Integer; begin Result := 0; end;
procedure TV.dep_007A2734(S: TSt); begin end;
procedure TV.sub_007A2E80(S: TSt);
var I, N: Integer;
begin
  if S <> nil then begin
    dep_007A2734(S);
    S.dep_00846A88(F18);
    S.dep_00846A88(F1C);
    S.dep_00846A88(F20);
    N := F24.GetCount;
    S.Write(N, 4);
    for I := 0 to F24.GetCount - 1 do S.dep_00846A88(F24.Get(I));
    S.Write(F28, 1);
    S.dep_00846A88(F2C);
    S.dep_00846A88(F30);
    S.dep_00846A88(F34);
    S.Write(F38.F1C, 16);
    S.Write(F40, 4);
    S.Write(F44, 4);
    S.Write(F48, 4);
    S.Write(F4C, 4);
    S.Write(F50, 1);
    S.Write(F54, 4);
    S.Write(F58, 1);
    S.Write(F59, 1);
    S.Write(F5B, 1);
    S.Write(F5C, 1);
    S.Write(F5D, 1);
    S.Write(F68, 1);
    S.Write(F69, 1);
    S.Write(F6C, 4);
    S.Write(F70, 4);
    S.Write(F64, 4);
    S.Write(F3C, 4);
    S.Write(F5A, 1);
    S.Write(F60, 4);
    S.Write(F74, 4);
    S.Write(F78, 12);
    S.Write(F84, 4);
    S.Write(F88, 12);
    S.Write(F94, 4);
  end;
end;
end.
