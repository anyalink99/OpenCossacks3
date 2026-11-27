//sym TV004C1A40.sub_004C1A40
unit GB004C1A40;
interface
type
TW1 = class(TObject)
  destructor Destroy; override;
  procedure dep_004C10FC(I: Integer);
  procedure dep_004C110C(I: Integer);
end;
TV004C1A40 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TW1;
  F14: Boolean;
  F15: Boolean;
  procedure dep_004C06C0;
  procedure dep_004C1564;
  function dep_004C180C(X, Y, Z, W: Integer): TW1;
  procedure dep_004C17D8(X: Integer; O: TW1);
  procedure dep_004C185C(X, Y, Z, W: Integer);
  procedure dep_004C189C(X, Y, Z, W, V: Integer);
  procedure dep_004C187C(X, Y, Z, W: Integer);
  procedure dep_004C15BC;
  procedure dep_004C1580;
  procedure sub_004C1A40(A, B, C, D, E: Integer; F: TW1);
end;
implementation
destructor TW1.Destroy; begin end;
procedure TW1.dep_004C10FC(I: Integer); begin end;
procedure TW1.dep_004C110C(I: Integer); begin end;
procedure TV004C1A40.dep_004C06C0; begin end;
procedure TV004C1A40.dep_004C1564; begin end;
function TV004C1A40.dep_004C180C(X, Y, Z, W: Integer): TW1; begin Result := nil; end;
procedure TV004C1A40.dep_004C17D8(X: Integer; O: TW1); begin end;
procedure TV004C1A40.dep_004C185C(X, Y, Z, W: Integer); begin end;
procedure TV004C1A40.dep_004C189C(X, Y, Z, W, V: Integer); begin end;
procedure TV004C1A40.dep_004C187C(X, Y, Z, W: Integer); begin end;
procedure TV004C1A40.dep_004C15BC; begin end;
procedure TV004C1A40.dep_004C1580; begin end;
procedure TV004C1A40.sub_004C1A40(A, B, C, D, E: Integer; F: TW1);
begin
  if F8 = 0 then dep_004C06C0;
  if (F10 <> nil) and not F14 then begin
    F10.Destroy;
    F10 := nil;
  end;
  F10 := F;
  if F10 <> nil then F14 := True else F14 := False;
  F15 := False;
  dep_004C1564;
  if F = nil then F10 := dep_004C180C($8D00, $81A6, D, E);
  if F <> nil then begin
    F10.dep_004C10FC(D);
    F10.dep_004C110C(E);
    dep_004C17D8($8D00, F10);
  end;
  if A = $DE0 then begin
    dep_004C185C($8D00, A, B, 0);
    dep_004C185C($8CE0, A, C, 0);
  end else if A = $806F then begin
    dep_004C189C($8D00, A, B, 0, 0);
    dep_004C189C($8CE0, A, C, 0, 0);
  end else begin
    dep_004C187C($8D00, A, B, 0);
    dep_004C187C($8CE0, A, C, 0);
  end;
  dep_004C15BC;
  dep_004C1580;
end;
end.
