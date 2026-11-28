unit GB004C18C0;
interface
type
TRB = class(TObject)
  destructor Destroy; override;
  procedure dep_004C10FC(W: Integer);
  procedure dep_004C110C(H: Integer);
end;
TFB = class(TObject) F4: Integer; F8: Integer; FC: Integer; F10: TRB; F14, F15: Boolean;
  procedure dep_004C06C0;
  procedure dep_004C0710;
  procedure dep_004C1564;
  procedure dep_004C1580;
  procedure dep_004C159C(A: Integer);
  procedure dep_004C15B0(A: Integer);
  procedure dep_004C15BC;
  function dep_004C180C(A, B, W, H: Integer): TRB;
  procedure dep_004C17D8(A: Integer; R: TRB);
  procedure dep_004C185C(A, T, X, Y: Integer);
  procedure dep_004C189C(A, T, X, Y, Z: Integer);
  procedure dep_004C187C(A, T, X, Y: Integer);
  procedure sub_004C18C0(Target, Tex, W, H: Integer; RB: TRB; B: Boolean);
end;
implementation
destructor TRB.Destroy; begin end;
procedure TRB.dep_004C10FC(W: Integer); begin end;
procedure TRB.dep_004C110C(H: Integer); begin end;
procedure TFB.dep_004C06C0; begin end;
procedure TFB.dep_004C0710; begin end;
procedure TFB.dep_004C1564; begin end;
procedure TFB.dep_004C1580; begin end;
procedure TFB.dep_004C159C(A: Integer); begin end;
procedure TFB.dep_004C15B0(A: Integer); begin end;
procedure TFB.dep_004C15BC; begin end;
function TFB.dep_004C180C(A, B, W, H: Integer): TRB; begin Result := nil; end;
procedure TFB.dep_004C17D8(A: Integer; R: TRB); begin end;
procedure TFB.dep_004C185C(A, T, X, Y: Integer); begin end;
procedure TFB.dep_004C189C(A, T, X, Y, Z: Integer); begin end;
procedure TFB.dep_004C187C(A, T, X, Y: Integer); begin end;
procedure TFB.sub_004C18C0(Target, Tex, W, H: Integer; RB: TRB; B: Boolean);
begin
  if F8 = 0 then dep_004C06C0;
  if (F10 <> nil) and not F14 then begin
    F10.Destroy;
    F10 := nil;
  end;
  F10 := RB;
  if F10 <> nil then F14 := True else F14 := False;
  F15 := B;
  dep_004C1564;
  if (RB = nil) and not F15 then
    F10 := dep_004C180C($8D00, $81A6, W, H);
  if RB <> nil then begin
    F10.dep_004C10FC(W);
    F10.dep_004C110C(H);
    dep_004C17D8($8D00, F10);
  end;
  if Target = $DE0 then begin
    if F15 then dep_004C185C($8D00, Target, Tex, 0)
    else dep_004C185C($8CE0, Target, Tex, 0);
  end else if Target = $806F then begin
    if F15 then dep_004C189C($8D00, Target, Tex, 0, 0)
    else dep_004C189C($8CE0, Target, Tex, 0, 0);
  end else begin
    if F15 then dep_004C187C($8D00, Target, Tex, 0)
    else dep_004C187C($8CE0, Target, Tex, 0);
  end;
  if F15 then begin
    dep_004C159C(0);
    dep_004C15B0(0);
  end;
  dep_004C15BC;
  dep_004C1580;
end;
end.
