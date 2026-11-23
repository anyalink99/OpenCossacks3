unit GB00568A78;
{$G+}
interface
uses GC00568A78;
type
TV00568A78 = class;
TW00568A78_1 = class;
TV00568A78 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00568A78_1;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..3] of Byte;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Byte;
  Pad2: array[0..6] of Byte;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  FEC: Integer;
  Pad3: array[0..7] of Byte;
  FF8: Single;
  Pad4: array[0..47] of Byte;
  F12C: Integer;
  procedure sub_00568A78;
end;
TW00568A78_1 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TV00568A78;
  Pad1: array[0..71] of Byte;
  FE4: Integer;
  FE8: Integer;
  Pad2: array[0..3] of Byte;
  FF0: Integer;
  FF4: Integer;
  Pad3: array[0..3] of Byte;
  FFC: Integer;
  F100: Integer;
  F104: Byte;
  Pad4: array[0..2] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Integer;
  F118: Integer;
  F11C: Integer;
  Pad5: array[0..3] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  Pad6: array[0..43] of Byte;
  F15C: Integer;
  F160: Integer;
end;
procedure dep_005674DC(P0: TObject);
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
procedure dep_005674DC(P0: TObject);
begin end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
procedure TV00568A78.sub_00568A78;
var L0: TW00568A78_1;
begin
  if (F12C <> -1) and (FBC <> -1) then begin
if (FB4 + FC4) > FB0 then begin
FB4 := (FB4 - 1);
end;
end;
  L0 := FA0;
  L0.F98 := Self;
  L0.F15C := FA4;
  L0.F160 := FA8;
  dep_005674DC(L0);
  L0.FE4 := FAC;
  L0.FE8 := FB0;
  if (FB4 > FB0) or (FB4 < FAC) then begin
FB4 := FAC;
end;
  L0.FF0 := FB4;
  L0.FF4 := FB8;
  L0.F104 := FD0;
  L0.F124 := FBC;
  L0.F128 := FC8;
  L0.F12C := FCC;
  L0.F108 := FD8;
  L0.F10C := FDC;
  L0.F110 := FE0;
  L0.F114 := FE4;
  L0.F118 := FE8;
  L0.F11C := FEC;
  if FF8 > dep_008F4BD4 then begin
L0.FFC := dep_004A6A5C((L0.F100 / FF8));
Exit;
end;
  L0.FFC := 0;
end;
end.
