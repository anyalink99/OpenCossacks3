unit GB0083B35C;
interface
type
TS = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TSR = record A, B: Integer; end;
PSR = ^TSR;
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
TF20 = class(TObject)
  procedure dep_0084A348(const X: TSR);
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10, F14, F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TF20;
  F24, F25, F26, F27, F28: TS;
  F29, F2A, F2B: Byte;
  F2C: TL;
  F30: Byte;
  Pad2: array[0..2] of Byte;
  F34: TL;
  procedure dep_00839488(S: TSt);
  procedure sub_0083B35C(S: TSt);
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
procedure TF20.dep_0084A348(const X: TSR); begin end;
procedure TV.dep_00839488(S: TSt); begin end;
procedure TV.sub_0083B35C(S: TSt);
var N, I: Integer; Str: AnsiString; B: Boolean;
begin
  if S <> nil then begin
    dep_00839488(S);
    S.Write(FC, 4);
    S.Write(F10, 4);
    S.Write(F14, 4);
    S.Write(F18, 4);
    S.Write(F1C, 1);
    F20.dep_0084A348(PSR(S)^);
    B := False;
    if e0 in F24 then B := True;
    S.Write(B, 1);
    B := False;
    if e1 in F24 then B := True;
    S.Write(B, 1);
    B := False;
    if e0 in F25 then B := True;
    S.Write(B, 1);
    B := False;
    if e1 in F25 then B := True;
    S.Write(B, 1);
    B := False;
    if e0 in F26 then B := True;
    S.Write(B, 1);
    B := False;
    if e1 in F26 then B := True;
    S.Write(B, 1);
    B := False;
    if e2 in F26 then B := True;
    S.Write(B, 1);
    B := False;
    if e0 in F27 then B := True;
    S.Write(B, 1);
    B := False;
    if e1 in F27 then B := True;
    S.Write(B, 1);
    B := False;
    if e0 in F28 then B := True;
    S.Write(B, 1);
    B := False;
    if e1 in F28 then B := True;
    S.Write(B, 1);
    S.Write(F29, 1);
    S.Write(F2A, 1);
    S.Write(F2B, 1);
    N := F2C.GetCount;
    S.Write(N, 4);
    for I := 0 to N - 1 do begin
      Str := F2C.Get(I);
      S.dep_00846A88(Str);
    end;
    S.Write(F30, 1);
    N := F34.GetCount;
    S.Write(N, 4);
    for I := 0 to N - 1 do begin
      Str := F34.Get(I);
      S.dep_00846A88(Str);
    end;
  end;
end;
end.
