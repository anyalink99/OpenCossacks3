unit GB007A58B4;
{$G+}
interface
uses GC007A58B4;
type
TW = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObject;
end;
TG = class(TObject)
  function dep_00890D28: TVec3;
end;
TV = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TG;
  Pad1: array[0..$B4-$48-1] of Byte;
  FB4: TV;
  Pad2: array[0..$104-$B8-1] of Byte;
  F104, F108, F10C, F110: Single;
  F114, F115: Boolean;
  Pad3: array[0..1] of Byte;
  F118, F11C: Single;
  Pad4: array[0..$124-$120-1] of Byte;
  F124: TVec3;
  Pad5: array[0..$14C-$130-1] of Byte;
  F14C: TVec3;
  F158: TVec3;
  F164: Boolean;
  Pad6: array[0..$1C0-$165-1] of Byte;
  F1C0, F1C4: Single;
  F1C8, F1C9, F1CA, F1CB: Boolean;
  F1CC: Single;
  Pad7: array[0..$1DC-$1D0-1] of Byte;
  F1DC: Single;
  F1E0: Boolean;
  Pad8: array[0..2] of Byte;
  F1E4, F1E8: AnsiString;
  Pad9: array[0..$1F0-$1EC-1] of Byte;
  F1F0, F1F4, F1F8, F1FC: Single;
  Pad10: array[0..$2F0-$200-1] of Byte;
  F2F0: Single;
  procedure dep_007A8DCC(const V: TVec3);
  function dep_007A6240: Integer;
  function dep_007A6258: Integer;
  procedure dep_007AB6BC;
  procedure sub_007A58B4;
end;
implementation
function TG.dep_00890D28: TVec3; begin end;
procedure TV.dep_007A8DCC(const V: TVec3); begin end;
function TV.dep_007A6240: Integer; begin Result := 0; end;
function TV.dep_007A6258: Integer; begin Result := 0; end;
procedure TV.dep_007AB6BC; begin end;
procedure TV.sub_007A58B4;
var V: TVec3;
begin
  F2F0 := 0;
  F104 := 0;
  F108 := 0;
  F10C := 0;
  F110 := 0;
  F114 := False;
  F164 := False;
  F115 := True;
  F118 := 0;
  F11C := 1;
  F1C0 := 1;
  F1C4 := 0.1;
  F1C8 := False;
  F1C9 := False;
  F1CA := False;
  F1CB := False;
  F1CC := 1;
  F1E4 := '';
  F1E8 := '';
  F1E0 := False;
  F1DC := 0;
  F124 := dep_008F4A68;
  dep_007A8DCC(dep_008F4A74);
  V := F44.dep_00890D28;
  F14C := V;
  if FB4 <> nil then begin
    V := FB4.F44.dep_00890D28;
    F158 := V;
  end else
    F158 := dep_008F4A98;
  F1F0 := -(dep_007A6240 / 2 - 0.0);
  F1F4 := dep_007A6240 / 2 - 0.0;
  F1F8 := -(dep_007A6258 / 2 - 0.0);
  F1FC := dep_007A6258 / 2 - 0.0;
  dep_007AB6BC;
end;
end.
