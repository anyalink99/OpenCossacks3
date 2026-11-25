unit GB00581080;
interface
type
TVec2 = record X, Y, Z: Single; end;
PSingles = ^TSingles;
TSingles = array[0..65535] of Single;
{$A1}
T18 = class(TObject)
end;
TT = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
  F1C: T18;
end;
TX = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: Single;
  Pad1: array[0..$C0-$AC-1] of Byte;
  FC0: Integer;
  FC4: Integer;
  Pad2: array[0..$D4-$C8-1] of Byte;
  FD4: PSingles;
  FD8: PSingles;
  Pad3: array[0..$E8-$DC-1] of Byte;
  FE8: TT;
  Pad4: array[0..$F8-$EC-1] of Byte;
  FF8: TT;
  procedure sub_00581080(P1, P2: Integer);
end;
{$A8}
function dep_00403A28: Extended;
function dep_004A368C(A: Integer; S: Single): TVec2;
procedure dep_004AFC6C(Mode: Cardinal); stdcall;
function dep_004E9BEC(T: T18): Integer;
procedure dep_004AFCA4(V: Integer); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function dep_00403A28: Extended; begin Result := 0; end;
function dep_004A368C(A: Integer; S: Single): TVec2; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
function dep_004E9BEC(T: T18): Integer; begin Result := 0; end;
procedure dep_004AFCA4(V: Integer); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_00581080(P1, P2: Integer);
var
  Sz: Single;
  J: Integer;
  V: TVec2;
  T: TT;
  I: Integer;
begin
  for J := 1 to FC0 do
  begin
    Sz := dep_00403A28 * 2 - 1;
    if Sz < 0 then
      V := dep_004A368C(P2, Sz)
    else
      V := dep_004A368C(P2, 0.8 * Sz);
    if J mod 3 = 0 then
      T := FE8
    else
      T := FF8;
    Sz := (dep_00403A28 + 0.1) * FA8 * 0.25;
    dep_004AFC6C(6);
    dep_004AFCA4(dep_004E9BEC(T.F18));
    dep_004AFE7C(V.X, V.Y);
    dep_004AFCA4(dep_004E9BEC(T.F1C));
    for I := 0 to FC4 - 1 do
      dep_004AFE7C(FD8^[I] * Sz + V.X, FD4^[I] * Sz + V.Y);
    dep_004AFCD4;
  end;
end;
end.
