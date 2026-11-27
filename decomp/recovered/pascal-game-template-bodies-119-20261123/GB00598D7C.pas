unit GB00598D7C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TCam = class(TObject)
  procedure dep_00890D00(const V: TVec3);
end;
TC44 = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: TCam;
end;
TC3C = class(TObject)
  Pad0: array[4..$B3] of Byte;
  FB4: TC44;
end;
TC40 = class(TObject)
  function dep_00872DBC: Double;
end;
TC8 = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C: TC44;
  F40: TC40;
end;
TC14 = class(TObject)
  function dep_004AFA90(T: Single): TVec3;
end;
TK = class(TObject)
  Pad0: array[4..9] of Byte;
  FA: Byte;
  FB: Byte;
  FC: Byte;
end;
TX = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: TC8;
  Pad1: array[$C..$F] of Byte;
  F10: Byte;
  Pad2: array[$11..$17] of Byte;
  F18: TC14;
  Pad3: array[$1C..$1F] of Byte;
  F20: Boolean;
  Pad4: array[$21..$2B] of Byte;
  F2C: Integer;
  F30: Single;
  Pad5: array[$34..$3B] of Byte;
  F3C: Single;
  Pad6: array[$40..$53] of Byte;
  F54: Single;
  Pad7: array[$58..$5B] of Byte;
  F5C: Single;
  Pad8: array[$60..$63] of Byte;
  F64: Single;
  Pad9: array[$68..$6B] of Byte;
  F6C: Single;
  PadA: array[$70..$7B] of Byte;
  F7C: TVec3;
  PadB: array[$88..$93] of Byte;
  F94: TVec3;
  PadC: array[$A0..$A7] of Byte;
  FA8: Double;
  PadD: array[$B0..$B7] of Byte;
  FB8: Double;
  function dep_00598904(T: Single): TVec3;
  function dep_00597F14: TK;
  function dep_00597E0C: Integer;
  function dep_00597F88: Byte;
  procedure sub_00598D7C(D: Double);
end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
implementation
procedure TCam.dep_00890D00(const V: TVec3); begin end;
function TC40.dep_00872DBC: Double; begin Result := 0; end;
function TC14.dep_004AFA90(T: Single): TVec3; begin end;
function TX.dep_00598904(T: Single): TVec3; begin end;
function TX.dep_00597F14: TK; begin Result := nil; end;
function TX.dep_00597E0C: Integer; begin Result := 0; end;
function TX.dep_00597F88: Byte; begin Result := 0; end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
procedure TX.sub_00598D7C(D: Double);
var
  L4, L8, LC: Single;
  L18: Double;
  V24: TVec3;
  K: TK;
begin
  if F20 then
  begin
    if F54 > 0 then
    begin
      L8 := F30 / (F2C / 1000);
      LC := 2 * F3C * F54 / L8;
      L18 := 1;
      if F8 <> nil then begin K := TK(F8.F40); if K <> nil then L18 := TC40(K).dep_00872DBC; end;
      F6C := D * L18 + F6C;
      L4 := 1;
      if F6C <= LC then
        L4 := F6C / LC;
      if (F64 - LC <= F6C) and (F6C <= F64) then
        L4 := 1 - (F6C - (F64 - LC)) / LC;
      if (F6C > LC) and (F64 - LC > F6C) then
        L4 := 1;
      F5C := F8.F40.dep_00872DBC * (D * L8 * L4) * L18 + F5C;
      if F54 <> 0 then
        if F5C / F54 >= 0 then
          if F5C / F54 <= 1 then
            case F10 of
              1..3:
                begin
                  V24 := dep_00598904(F5C / F54);
                  F8.F3C.F44.dep_00890D00(V24);
                end;
              4:
                begin
                  V24 := dep_00598904(1 - F5C / F54);
                  F8.F3C.F44.dep_00890D00(V24);
                end;
            end;
    end;
  end
  else
  begin
    L18 := FB8 / FA8;
    if F8 <> nil then
    begin
      K := dep_00597F14;
      if K <> nil then
        case K.FC of
          1: L18 := -Cos(Pi * L18) / 2 + 0.5;
          2: L18 := Sqr(L18);
          3: L18 := Sqrt(L18);
        end;
      if (K <> nil) and (F8.F3C <> nil) then
      begin
        if (dep_00597E0C > 0) and (K.FA = 1) then
        begin
          if dep_00597F88 = 4 then
          begin
            V24 := F18.dep_004AFA90(dep_00597E0C + (1 - L18));
            F8.F3C.F44.dep_00890D00(V24);
          end
          else
          begin
            V24 := F18.dep_004AFA90(dep_00597E0C + L18 - 1);
            F8.F3C.F44.dep_00890D00(V24);
          end;
        end
        else if (dep_00597F88 = 4) and (K.FA = 1) then
        begin
          V24 := F18.dep_004AFA90(1 - L18);
          F8.F3C.F44.dep_00890D00(V24);
        end
        else
        begin
          V24 := dep_004A2C00(F7C, F94, L18);
          F8.F3C.F44.dep_00890D00(V24);
        end;
      end;
    end;
    L18 := 1;
    if F8 <> nil then begin K := TK(F8.F40); if K <> nil then L18 := TC40(K).dep_00872DBC; end;
    FB8 := D * L18 + FB8;
  end;
end;
end.
