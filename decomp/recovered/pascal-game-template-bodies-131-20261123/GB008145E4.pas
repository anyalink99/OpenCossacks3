unit GB008145E4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TPt = record X, Y, Z: Single; N: TVec3; Pad: Single; C: TVec4; Pad2: Single; end;
TEv = procedure(var Z: Single; var N: TVec3; X, Y: Single; var C: TVec4) of object;
TItem = class(TObject)
  F4: Single;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: Integer;
  F18: Integer;
end;
TL38 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
TF12C = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL38;
  Pad1: array[0..$48-$3C-1] of Byte;
  F48: TEv;
end;
TX = class(TObject)
  Pad0: array[0..$12C-5] of Byte;
  F12C: TF12C;
  procedure Outer;
end;
procedure dep_004AFC94(V: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
implementation
function TL38.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure dep_004AFC94(V: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure TX.Outer;
var Q: TVec4;
  procedure sub_008145E4(A, B: Integer; R: TVec4; H: Single);
  var I: Integer; DX, DY: Single; L: TPt; It: TItem;
  begin
    dep_004AFC94(@R);
    for I := F12C.F38.FC - 1 downto 0 do
    begin
      It := F12C.F38.dep_0089DF30(I);
      DX := (It.FC - It.F4) / It.F14;
      DY := (It.F10 - It.F8) / It.F18;
      L.X := It.F4;
      while L.X <= It.FC do
      begin
        dep_004AFC6C(3);
        L.Y := It.F8;
        while L.Y <= It.F10 do
        begin
          F12C.F48(L.Z, L.N, L.X, L.Y, L.C);
          dep_004AFE94(L.X, L.Y, L.Z + H);
          L.Y := L.Y + DY;
        end;
        dep_004AFCD4;
        L.X := L.X + A * DX;
      end;
      L.Y := It.F8;
      while L.Y <= It.F10 do
      begin
        dep_004AFC6C(3);
        L.X := It.F4;
        while L.X <= It.FC do
        begin
          F12C.F48(L.Z, L.N, L.X, L.Y, L.C);
          dep_004AFE94(L.X, L.Y, L.Z + H);
          L.X := L.X + DX;
        end;
        dep_004AFCD4;
        L.Y := L.Y + B * DY;
      end;
    end;
  end;
begin
  sub_008145E4(1, 2, Q, 0);
end;
end.
