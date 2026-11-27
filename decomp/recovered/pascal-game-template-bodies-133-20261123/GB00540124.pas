unit GB00540124;
interface
type
TFontLike = class(TObject)
  function dep_00431B0C: Integer;
  function dep_00431A5C: AnsiString;
end;
TF4 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
end;
TEC = class(TObject)
  F4: TF4;
end;
TMgr = class(TObject)
  procedure dep_005410D0(P: TEC; Q: TObject);
  function dep_005406D8(const S: AnsiString; R: Integer; X: Integer; B4, B8: Single; A, B: Integer; Owner: TObject): TEC;
end;
TP00540124 = class(TObject)
  procedure sub_00540124(const P; B: Byte; C: Byte);
end;
TX = class(TP00540124)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TFontLike;
  Pad1: array[0..$B4-$AC-1] of Byte;
  FB4: Single;
  FB8: Single;
  Pad2: array[0..$D4-$BC-1] of Byte;
  FD4: Single;
  Pad3: array[0..$E8-$D8-1] of Byte;
  FE8: Boolean;
  FE9: Boolean;
  Pad4: array[0..1] of Byte;
  FEC: TEC;
  function dep_0053F6B0: Integer;
  function dep_0053F6D4: Boolean;
  procedure dep_005400D4(var A, B: Integer);
  procedure sub_00540124(const P; B: Byte; C: Byte);
end;
function dep_0053EC18: TMgr;
function dep_004A6A5C(X: Single): Integer;
implementation
function TFontLike.dep_00431B0C: Integer; begin Result := 0; end;
function TFontLike.dep_00431A5C: AnsiString; begin Result := ''; end;
procedure TMgr.dep_005410D0(P: TEC; Q: TObject); begin end;
function TMgr.dep_005406D8(const S: AnsiString; R: Integer; X: Integer; B4, B8: Single; A, B: Integer; Owner: TObject): TEC; begin Result := nil; end;
procedure TP00540124.sub_00540124(const P; B: Byte; C: Byte); begin end;
function TX.dep_0053F6B0: Integer; begin Result := 0; end;
function TX.dep_0053F6D4: Boolean; begin Result := False; end;
procedure TX.dep_005400D4(var A, B: Integer); begin end;
function dep_0053EC18: TMgr; begin Result := nil; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
procedure TX.sub_00540124(const P; B: Byte; C: Byte);
var A, B2: Integer; S: TFontLike;
begin
  if (dep_0053F6B0 > 0) and (FE9 or ((FEC <> nil) and (FEC.F4.F8 = 0) and not dep_0053F6D4)) then
  begin
    S := FA8;
    dep_0053EC18.dep_005410D0(FEC, Self);
    dep_005400D4(A, B2);
    if FE8 then
      FEC := dep_0053EC18.dep_005406D8(S.dep_00431A5C, dep_004A6A5C(FD4), S.dep_00431B0C, FB4, FB8, A, B2, Self)
    else
      FEC := dep_0053EC18.dep_005406D8(S.dep_00431A5C, 0, S.dep_00431B0C, FB4, FB8, A, B2, Self);
    FE9 := False;
  end;
  inherited sub_00540124(P, B, C);
end;
end.
