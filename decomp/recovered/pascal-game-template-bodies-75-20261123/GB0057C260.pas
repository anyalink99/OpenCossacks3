unit GB0057C260;
interface
type
TA = class(TObject)
  procedure dep_0057BB30(D: Double);
  procedure dep_0057BB5C(D: Double);
  procedure dep_0057BAFC(D: Double);
  procedure dep_0057B9F8(D: Double);
  procedure dep_0057BA94(D: Double);
  procedure dep_0057BAC8(D: Double);
  procedure dep_0057B8F4(D: Double);
  procedure dep_0057B928(D: Double);
  procedure dep_0057B990(D: Double);
  procedure dep_0057B9C4(D: Double);
  procedure dep_0057B95C(D: Double);
end;
TB = class(TObject)
  Pad0: array[0..$D0-$4-1] of Byte;
  FD0: Double;
  FD8: Double;
  FE0: Double;
  Pad1: array[0..$120-$E8-1] of Byte;
  F120: Double;
  F128: Double;
  Pad2: array[0..$218-$130-1] of Byte;
  F218: Double;
  F220: Double;
end;
TC = class(TObject)
  Pad0: array[0..$138-$4-1] of Byte;
  F138: Double;
  Pad1: array[0..$1D8-$140-1] of Byte;
  F1D8: Double;
  F1E0: Double;
  F1E8: Double;
  Pad2: array[0..$290-$1F0-1] of Byte;
  F290: Double;
  F298: Double;
end;
TV = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  Pad1: array[0..3] of Byte;
  F3C: Byte;
  Pad2: array[0..$48-$3D-1] of Byte;
  F48: TC;
  Pad3: array[0..3] of Byte;
  F50: Double;
  F58: Double;
  F60: Double;
  F68: Double;
  F70: Double;
  F78: Double;
  F80: Double;
  F88: Double;
  F90: Double;
  F98: Double;
  FA0: Double;
  FA8: Double;
  FB0: Double;
  procedure sub_0057C260;
end;
implementation
procedure TA.dep_0057BB30(D: Double); begin end;
procedure TA.dep_0057BB5C(D: Double); begin end;
procedure TA.dep_0057BAFC(D: Double); begin end;
procedure TA.dep_0057B9F8(D: Double); begin end;
procedure TA.dep_0057BA94(D: Double); begin end;
procedure TA.dep_0057BAC8(D: Double); begin end;
procedure TA.dep_0057B8F4(D: Double); begin end;
procedure TA.dep_0057B928(D: Double); begin end;
procedure TA.dep_0057B990(D: Double); begin end;
procedure TA.dep_0057B9C4(D: Double); begin end;
procedure TA.dep_0057B95C(D: Double); begin end;
procedure TV.sub_0057C260;
begin
  F30.dep_0057BB30(0);
  F30.dep_0057BB5C(0);
  F30.dep_0057BAFC(0);
  F30.dep_0057B9F8(0);
  F30.dep_0057BA94(0);
  F30.dep_0057BAC8(0);
  F30.dep_0057B8F4(0);
  F30.dep_0057B928(0);
  F30.dep_0057B990(0);
  F30.dep_0057B9C4(0);
  F30.dep_0057B95C(0);
  F34.F220 := 0;
  F34.F218 := 0;
  F34.F120 := 0;
  F34.F128 := 0;
  F34.FD0 := 0;
  F34.FD8 := 0;
  F34.FE0 := 0;
  if F48 <> nil then
  begin
    F48.F138 := 0;
    F48.F298 := 0;
    F48.F290 := 0;
    F48.F1E8 := 0;
    F48.F1D8 := 0;
    F48.F1E0 := 0;
  end;
  if F3C = 2 then
  begin
    F30.dep_0057BB30(F60);
    F30.dep_0057BB5C(F68);
    F30.dep_0057BAFC(F70);
    F30.dep_0057B9F8(F78);
    F30.dep_0057BA94(F80);
    F30.dep_0057BAC8(F88);
    F30.dep_0057B8F4(FB0);
    F30.dep_0057B928(FA8);
    F30.dep_0057B990(F98);
    F30.dep_0057B9C4(F90);
    F30.dep_0057B95C(FA0);
  end
  else if F3C = 1 then
  begin
    F34.F220 := F50;
    F34.F218 := F58;
    F34.F120 := F80;
    F34.F128 := F88;
    F34.FD0 := F60;
    F34.FD8 := F70;
    F34.FE0 := F68;
    if F48 <> nil then
    begin
      F48.F138 := F78;
      F48.F298 := FB0;
      F48.F290 := FA8;
      F48.F1E8 := F98;
      F48.F1D8 := F90;
      F48.F1E0 := FA0;
    end;
  end;
end;
end.
