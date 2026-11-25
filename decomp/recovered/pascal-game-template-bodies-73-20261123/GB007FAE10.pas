unit GB007FAE10;
interface
type
TVec3 = record X, Y, Z: Single; end;
TG = class(TObject)
  procedure dep_00890CA4(X, Y, Z: Single);
  procedure dep_00890C10(X, Y, Z: Single);
end;
TS = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44, F48, F4C, F50: TG;
  Pad1: array[$54..$10F] of Byte;
  F110, F11C: TVec3;
  Pad2: array[$128..$12B] of Byte;
  F12C, F138, F144: TVec3;
end;
TV = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: TS;
  procedure sub_007FAE10(const Name: AnsiString; X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TG.dep_00890CA4(X, Y, Z: Single); begin end;
procedure TG.dep_00890C10(X, Y, Z: Single); begin end;
procedure TV.sub_007FAE10(const Name: AnsiString; X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'Position') then F14.F44.dep_00890CA4(X, Y, Z)
  else if dep_0040BE30(Name, 'Scale') then F14.F50.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'Direction') then F14.F48.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'Up') then F14.F4C.dep_00890C10(X, Y, Z)
  else if dep_0040BE30(Name, 'StartPosition') then F14.F110 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'EndPosition') then F14.F11C := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'TexScale') then F14.F12C := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'TexScroll') then F14.F138 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'TexOffset') then F14.F144 := dep_004A2144(X, Y, Z)
  else if dep_0040BE30(Name, 'CurrTimePosition') then begin
    F14.F110 := dep_004A2144(X, Y, Z);
    F14.F44.dep_00890CA4(X, Y, Z);
    F14.F11C := dep_004A2144(X, Y, Z);
  end;
end;
end.
