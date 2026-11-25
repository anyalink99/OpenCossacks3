unit GB00848D8C;
interface
type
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
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: AnsiString;
  F18, F19, F1A, F1B, F1C, F1D, F1E, F1F, F20, F21, F22: Byte;
  Pad1: array[0..0] of Byte;
  F24, F28, F2C: TL;
  F30, F34: Integer;
  F38: Byte;
  Pad2: array[0..2] of Byte;
  F3C, F40, F44, F48: AnsiString;
  F4C: Byte;
  procedure sub_00848D8C(S: TSt);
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
procedure TV.sub_00848D8C(S: TSt);
var I, N: Integer; Str: AnsiString;
begin
  if S <> nil then begin
    S.dep_00846A88(FC);
    S.Write(F10, 4);
    S.dep_00846A88(F14);
    S.Write(F18, 1);
    S.Write(F19, 1);
    S.Write(F1A, 1);
    S.Write(F1B, 1);
    S.Write(F1C, 1);
    S.Write(F1D, 1);
    S.Write(F1E, 1);
    S.Write(F1F, 1);
    S.Write(F20, 1);
    S.Write(F21, 1);
    S.Write(F22, 1);
    N := F24.GetCount;
    S.Write(N, 4);
    for I := 0 to N - 1 do begin
      Str := F24.Get(I);
      S.dep_00846A88(Str);
    end;
    N := F28.GetCount;
    S.Write(N, 4);
    for I := 0 to N - 1 do begin
      Str := F28.Get(I);
      S.dep_00846A88(Str);
    end;
    N := F2C.GetCount;
    S.Write(N, 4);
    for I := 0 to N - 1 do begin
      Str := F2C.Get(I);
      S.dep_00846A88(Str);
    end;
    S.Write(F30, 4);
    S.Write(F34, 4);
    S.Write(F38, 1);
    S.dep_00846A88(F3C);
    S.dep_00846A88(F40);
    S.dep_00846A88(F44);
    S.dep_00846A88(F48);
    S.Write(F4C, 1);
  end;
end;
end.
