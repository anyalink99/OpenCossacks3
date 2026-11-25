unit GB0083B61C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
end;
TL = class(TObject)
  procedure W00; virtual;
  procedure W04; virtual;
  procedure W08; virtual;
  procedure W0C; virtual;
  procedure W10; virtual;
  procedure W14; virtual;
  procedure W18; virtual;
  procedure W1C; virtual;
  procedure W20; virtual;
  procedure W24; virtual;
  procedure W28; virtual;
  procedure W2C; virtual;
  procedure W30; virtual;
  procedure W34; virtual;
  function Add(const S: AnsiString): Integer; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure Clear; virtual;
end;
TV = class(TObject)
  Pad0: array[0..7] of Byte;
  FC, F10, F14, F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TObject;
  F24, F25, F26, F27, F28: TES;
  F29, F2A, F2B: Byte;
  F2C: TL;
  F30: Byte;
  Pad2: array[0..2] of Byte;
  F34: TL;
  procedure dep_008394B8(S: TS);
  procedure sub_0083B61C(S: TS);
end;
procedure dep_0084A298(O: TObject; S: TS);
procedure dep_00846A44(S: TS; var R: AnsiString);
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TL.Add(const S: AnsiString): Integer; begin Result := 0; end;
procedure TL.W00; begin end;
procedure TL.W04; begin end;
procedure TL.W08; begin end;
procedure TL.W0C; begin end;
procedure TL.W10; begin end;
procedure TL.W14; begin end;
procedure TL.W18; begin end;
procedure TL.W1C; begin end;
procedure TL.W20; begin end;
procedure TL.W24; begin end;
procedure TL.W28; begin end;
procedure TL.W2C; begin end;
procedure TL.W30; begin end;
procedure TL.W34; begin end;
procedure TL.V3C; begin end;
procedure TL.V40; begin end;
procedure TL.Clear; begin end;
procedure dep_0084A298(O: TObject; S: TS); begin end;
procedure dep_00846A44(S: TS; var R: AnsiString); begin end;
procedure TV.dep_008394B8(S: TS); begin end;
procedure TV.sub_0083B61C(S: TS);
var N: Integer; Str: AnsiString; B: Boolean; I: Integer;
begin
  if S <> nil then
  begin
    dep_008394B8(S);
    S.Read(FC, 4);
    S.Read(F10, 4);
    S.Read(F14, 4);
    S.Read(F18, 4);
    S.Read(F1C, 1);
    dep_0084A298(F20, S);
    F24 := [];
    S.Read(B, 1); if B then F24 := F24 + [e0];
    S.Read(B, 1); if B then F24 := F24 + [e1];
    F25 := [];
    S.Read(B, 1); if B then F25 := F25 + [e0];
    S.Read(B, 1); if B then F25 := F25 + [e1];
    F26 := [];
    S.Read(B, 1); if B then F26 := F26 + [e0];
    S.Read(B, 1); if B then F26 := F26 + [e1];
    S.Read(B, 1); if B then F26 := F26 + [e2];
    F27 := [];
    S.Read(B, 1); if B then F27 := F27 + [e0];
    S.Read(B, 1); if B then F27 := F27 + [e1];
    F28 := [];
    S.Read(B, 1); if B then F28 := F28 + [e0];
    S.Read(B, 1); if B then F28 := F28 + [e1];
    S.Read(F29, 1);
    S.Read(F2A, 1);
    S.Read(F2B, 1);
    F2C.Clear;
    S.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      dep_00846A44(S, Str);
      F2C.Add(Str);
    end;
    S.Read(F30, 1);
    F34.Clear;
    S.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      dep_00846A44(S, Str);
      F34.Add(Str);
    end;
  end;
end;
end.
