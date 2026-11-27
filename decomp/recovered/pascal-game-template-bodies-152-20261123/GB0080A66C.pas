unit GB0080A66C;
interface
type
TAffineVector = array[0..2] of Single;
PAffineVector = ^TAffineVector;
TColorVector = array[0..3] of Single;
TTexPoint = record S, T: Single; end;
TGetHeight = procedure(const X, Y: Single; var Z: Single; var Color: TColorVector; var TexPoint: TTexPoint) of object;
THF = class
  Pad0: array[0..$B8-5] of Byte;
  FB8: TGetHeight;
end;
TPo = class
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TGs = class
  procedure dep_0088F970;
  procedure dep_0088F99C;
end;
TRCI = record
  Pad0: array[0..$64-1] of Byte;
  F64: TGs;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TX0080A66C = class
  Pad0: array[0..$44-5] of Byte;
  F44: TPo;
  Pad1: array[0..$AC-$48-1] of Byte;
  FAC: THF;
  FB0: Single;
  FB4: Single;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Single;
  FD4: Single;
  FD8: Single;
  FDC: TAffineVector;
  Pad2: array[0..$10C-$E8-1] of Byte;
  F10C: Single;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  F114: Boolean;
  Pad3: array[0..$14C-$115-1] of Byte;
  F14C: Integer;
  function dep_0080A2D4: Single;
  procedure sub_0080A66C(var rci: TRCI);
end;
var dep_008FC6BC: PAffineVector;
function dep_004A6AA0(V: Single): Integer;
function dep_004A2144(X, Y, Z: Single): TAffineVector;
procedure dep_004A328C(var V: TAffineVector);
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFE6C(X, Y, Z: Double); stdcall;
procedure dep_004AFDDC(A, X, Y, Z: Double); stdcall;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD94(V: Pointer); stdcall;
procedure dep_004AFE04(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
implementation
procedure TGs.dep_0088F970; begin end;
procedure TGs.dep_0088F99C; begin end;
function TX0080A66C.dep_0080A2D4: Single; begin Result := 0; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TAffineVector; begin end;
procedure dep_004A328C(var V: TAffineVector); begin end;
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFE6C(X, Y, Z: Double); stdcall; begin end;
procedure dep_004AFDDC(A, X, Y, Z: Double); stdcall; begin end;
procedure dep_004AFDEC(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFE04(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
procedure TX0080A66C.sub_0080A66C(var rci: TRCI);
var
  Angle: Single;
  Ht: Single;
  MinX, MinY: Integer;
  W, H: Single;
  TexP: TTexPoint;
  Pos: array of array of TAffineVector;
  Nrm: array of array of TAffineVector;
  Tex: array of array of TTexPoint;
  Color: TColorVector;
  MaxX, MaxY: Integer;
  I, J: Integer;
begin
  while False and (@Self = nil) do ;
  F14C := 0;
  if (FAC = nil) or rci.F102 then
    Exit;
  if FC4 <> 0 then
    W := FB0 * FC4
  else
    W := FB0;
  if FC8 <> 0 then
    H := FB4 * FC8
  else
    H := FB4;
  MinX := dep_004A6AA0(F44.F1C - W * 0.5);
  MinY := dep_004A6AA0(F44.F24 - H * 0.5);
  MaxX := dep_004A6AA0(W * 0.5 + F44.F1C + 1);
  MaxY := dep_004A6AA0(H * 0.5 + F44.F24 + 1);
  SetLength(Pos, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Nrm, MaxY - MinY + 1, MaxX - MinX + 1);
  SetLength(Tex, MaxY - MinY + 1, MaxX - MinX + 1);
  for I := 0 to Length(Pos) - 1 do
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      Pos[I][J] := dep_004A2144(MinX + J, 0, MinY + I);
      FAC.FB8(Pos[I][J][0], -Pos[I][J][2], Pos[I][J][1], Color, TexP);
      Pos[I][J][1] := Pos[I][J][1] + F10C;
      Nrm[I][J] := dep_008FC6BC^;
      FAC.FB8(Pos[I][J][0], -(Pos[I][J][2] + 1), Ht, Color, TexP);
      Nrm[I][J][2] := Pos[I][J][1] - Ht + Nrm[I][J][2];
      FAC.FB8(Pos[I][J][0], -(Pos[I][J][2] - 1), Ht, Color, TexP);
      Nrm[I][J][2] := Ht - Pos[I][J][1] + Nrm[I][J][2];
      FAC.FB8(Pos[I][J][0] + 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Pos[I][J][1] - Ht + Nrm[I][J][0];
      FAC.FB8(Pos[I][J][0] - 1, -Pos[I][J][2], Ht, Color, TexP);
      Nrm[I][J][0] := Ht - Pos[I][J][1] + Nrm[I][J][0];
      dep_004A328C(Nrm[I][J]);
      if F114 then
      begin
        Tex[I][J].T := (dep_004A2144(MinX + J, 0, MinY + I)[0] - (F44.F1C - W * 0.5)) / W;
        Tex[I][J].S := (dep_004A2144(MinX + J, 0, MinY + I)[2] - (F44.F24 - H * 0.5)) / H;
      end
      else
      begin
        Tex[I][J].S := (dep_004A2144(MinX + J, 0, MinY + I)[0] - (F44.F1C - W * 0.5)) / W;
        Tex[I][J].T := (dep_004A2144(MinX + J, 0, MinY + I)[2] - (F44.F24 - H * 0.5)) / H;
      end;
    end;
  if F110 then
    Angle := dep_0080A2D4
  else
    Angle := 0;
  if F114 then
    Angle := Angle - 90;
  FDC := dep_004A2144(F44.F1C, Pos[Length(Pos) div 2][Length(Pos[0]) div 2][1], F44.F24);
  dep_004AFD74($1702);
  dep_004AFDCC;
  dep_004AFD4C;
  if F113 then
  begin
    if F110 or F114 then
    begin
      dep_004AFE6C(0.5, 0.5, 0);
      dep_004AFDDC(Angle, 0, 0, 1);
      dep_004AFE6C(-0.5, -0.5, 0);
    end;
    if F112 then
      dep_004AFE6C(FB8, FBC, 0);
  end
  else
  begin
    if F112 then
      dep_004AFE6C(FB8, FBC, 0);
    if F110 or F114 then
    begin
      dep_004AFE6C(0.5, 0.5, 0);
      dep_004AFDDC(Angle, 0, 0, 1);
      dep_004AFE6C(-0.5, -0.5, 0);
    end;
  end;
  if F111 then
    dep_004AFDEC(FD0, FD4, 0);
  dep_004AFD74($1700);
  dep_004AFDCC;
  dep_004AFE74(-F44.F1C, -F44.F20, -F44.F24);
  rci.F64.dep_0088F970;
  dep_004AFC6C(5);
  for I := 0 to Length(Pos) - 2 do
  begin
    for J := 0 to Length(Pos[I]) - 1 do
    begin
      dep_004AFD94(@Nrm[I + 1][J]);
      dep_004AFE04(@Tex[I + 1][J]);
      dep_004AFE9C(@Pos[I + 1][J]);
      dep_004AFD94(@Nrm[I][J]);
      dep_004AFE04(@Tex[I][J]);
      dep_004AFE9C(@Pos[I][J]);
    end;
    if I < Length(Pos) - 2 then
    begin
      dep_004AFE9C(@Pos[I][Length(Pos[I]) - 1]);
      dep_004AFE9C(@Pos[I + 2][0]);
    end;
  end;
  dep_004AFCD4;
  rci.F64.dep_0088F99C;
  dep_004AFDBC;
  dep_004AFD74($1702);
  dep_004AFDBC;
  dep_004AFD74($1700);
  F14C := (Length(Pos) - 1) * (Length(Pos[0]) - 1) * 2;
end;

end.
