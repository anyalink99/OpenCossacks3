//keep_classes ["TC007AF5E8"]
unit GB007E5AA4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec2 = record X, Y: Single; end;
TN = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TVec3;
end;
TList2 = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A96E8(I: Integer);
end;
TD004A9B84 = class(TList2) constructor dep_004A9B84; end; TD004A9B84C = class of TD004A9B84;
TSeg = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TVec2;
  F18: TVec2;
  procedure dep_0085DDF0;
  procedure dep_0085F800(L: TList2);
end;
TW4 = class(TObject)
  function dep_007D9374(const V: TVec3): TVec2;
end;
TW10C = class(TObject)
  F4: TW4;
  Pad0: array[0..$C-9] of Byte;
  FC: TSeg;
end;
TOb = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TW10C;
end;
TC007AF5E8 = class(TOb)
end;
TW1C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(L: TList2); virtual;
  procedure dep_004A96C4;
  procedure dep_004A9D4C(L: TList2);
end;
TV007E5AA4 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TW1C;
  function dep_007E5890(I: Integer; A, B: Single): TN;
  procedure dep_007E594C;
  procedure dep_007E59F0(O: TOb; L: TList2);
  function dep_007E56BC(A, B: TN; C: Integer): Boolean;
  function sub_007E5AA4(O: TOb; P1, P2: TVec3): Boolean;
end;
var dep_004A89AC: TD004A9B84C;
implementation
procedure TList2.dep_004A96E8(I: Integer); begin end;
constructor TD004A9B84.dep_004A9B84; begin end;
procedure TSeg.dep_0085DDF0; begin end;
procedure TSeg.dep_0085F800(L: TList2); begin end;
function TW4.dep_007D9374(const V: TVec3): TVec2; begin Result.X := 0; end;
procedure TW1C.V0; begin end;
procedure TW1C.V1; begin end;
procedure TW1C.Assign(L: TList2); begin end;
procedure TW1C.dep_004A96C4; begin end;
procedure TW1C.dep_004A9D4C(L: TList2); begin end;
function TV007E5AA4.dep_007E5890(I: Integer; A, B: Single): TN; begin Result := nil; end;
procedure TV007E5AA4.dep_007E594C; begin end;
procedure TV007E5AA4.dep_007E59F0(O: TOb; L: TList2); begin end;
function TV007E5AA4.dep_007E56BC(A, B: TN; C: Integer): Boolean; begin Result := False; end;
function TV007E5AA4.sub_007E5AA4(O: TOb; P1, P2: TVec3): Boolean;
var N1, N2: TN; Seg: TSeg; L: TList2;
begin
  if O is TC007AF5E8 then begin
    N1 := dep_007E5890(-1, P1.X, P1.Z);
    N2 := dep_007E5890(-1, P2.X, P2.Z);
    dep_007E594C;
    L := dep_004A89AC.dep_004A9B84;
    Seg := O.F10C.FC;
    Seg.F10 := O.F10C.F4.dep_007D9374(P1);
    Seg.F18 := O.F10C.F4.dep_007D9374(N1.F50);
    Seg.dep_0085DDF0;
    Seg.dep_0085F800(L);
    dep_007E59F0(O, L);
    L.dep_004A96E8(L.F8 - 1);
    F1C.dep_004A96C4;
    F1C.Assign(L);
    Result := dep_007E56BC(N1, N2, 0);
    if Result then begin
      Seg.F10 := O.F10C.F4.dep_007D9374(N2.F50);
      Seg.F18 := O.F10C.F4.dep_007D9374(P2);
      Seg.dep_0085DDF0;
      Seg.dep_0085F800(L);
      dep_007E59F0(O, L);
      L.dep_004A96E8(0);
      F1C.dep_004A9D4C(L);
    end else
      F1C.dep_004A96C4;
    L.Destroy;
  end else
    Result := False;
end;
end.
