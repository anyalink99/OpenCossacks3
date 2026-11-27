unit GB0058E7C0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TTm = class(TObject)
  function dep_00872EF8: Word;
  function dep_00872EEC: Word;
  function dep_00872EE0: Word;
  function dep_00872ED4: Word;
end;
TQ = class(TObject)
  F4: Boolean; F8: TTm; FC, FE, F10, F12, F14: Word; F16: Boolean; Pad0: array[0..$28-$17-1] of Byte;
  F28: TVec4; F38: Word; F3A: Boolean; Pad2: array[0..$40-$3B-1] of Byte;
  F40: Word; Pad3: array[0..1] of Byte; F44: Integer; F48: TVec4; F58: Integer;
  procedure dep_0058EAD0(W: Word);
  procedure dep_0058EB00(I: Integer);
  procedure dep_0058EB90(W: Word);
  procedure dep_0058EC94(W: Word);
  procedure dep_0058EC10(const V: TVec4);
  procedure dep_0058EC20(const V: TVec4);
  procedure sub_0058E7C0;
end;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_0043A394(A, B: Integer): Integer;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
function dep_004A225C(X, Y, Z, W: Single): TVec4;
implementation
function TTm.dep_00872EF8: Word; begin Result := 0; end;
function TTm.dep_00872EEC: Word; begin Result := 0; end;
function TTm.dep_00872EE0: Word; begin Result := 0; end;
function TTm.dep_00872ED4: Word; begin Result := 0; end;
procedure TQ.dep_0058EAD0(W: Word); begin end;
procedure TQ.dep_0058EB00(I: Integer); begin end;
procedure TQ.dep_0058EB90(W: Word); begin end;
procedure TQ.dep_0058EC94(W: Word); begin end;
procedure TQ.dep_0058EC10(const V: TVec4); begin end;
procedure TQ.dep_0058EC20(const V: TVec4); begin end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_0043A394(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function dep_004A225C(X, Y, Z, W: Single): TVec4; begin end;
procedure TQ.sub_0058E7C0;
var T: Single; V4: TVec4; N: Integer; D, E: Word;
begin
  if not F4 then Exit;
  Randomize;
  T := 1;
  N := F8.dep_00872EF8 + F8.dep_00872EEC * 60 + F8.dep_00872EE0 * 60 * 60 + F8.dep_00872ED4 * 60 * 60 * 24;
  if F8 <> nil then begin
    D := F10;
    if D > 0 then begin
      T := (N - F44) / D;
      if T <= 0 then T := 1 else T := dep_004A6E64(T, 0, 1);
    end;
  end;
  dep_0058EAD0(dep_004A6A5C(dep_004A2B6C(F40, FE, T)));
  if F16 and (T = 1) then begin
    dep_0058EB00(dep_0043A394(F12, F14));
    dep_0058EB90(Random(3600) + 3600);
  end;
  T := 1;
  N := F8.dep_00872EF8 + F8.dep_00872EEC * 60 + F8.dep_00872EE0 * 60 * 60 + F8.dep_00872ED4 * 60 * 60 * 24;
  if F8 <> nil then begin
    E := F38;
    if E > 0 then
      T := dep_004A6E64((N - F58) / E, 0, 1);
  end;
  dep_0058EC10(dep_004A2DB0(F48, F28, T));
  if F3A and (T = 1) then begin
    V4 := dep_004A225C((Random - 0.5) * 2, 0, (Random - 0.5) * 2, 1);
    dep_0058EC20(V4);
    dep_0058EC94(Random(3600) + 3600);
  end;
end;
end.
