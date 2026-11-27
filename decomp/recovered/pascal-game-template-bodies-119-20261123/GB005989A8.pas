unit GB005989A8;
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
  F3C: TC3C;
  F40: TC40;
end;
TC14 = class(TObject)
  function dep_004AFA90(T: Single): TVec3;
end;
TK = class(TObject)
  Pad0: array[4..8] of Byte;
  F9: Byte;
  FA: Byte;
  FB: Byte;
end;
TX = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: TC8;
  Pad1: array[$C..$F] of Byte;
  F10: Byte;
  Pad2: array[$11..$13] of Byte;
  F14: TC14;
  Pad3: array[$18..$1F] of Byte;
  F20: Boolean;
  Pad4: array[$21..$23] of Byte;
  F24: Integer;
  F28: Single;
  Pad5: array[$2C..$3B] of Byte;
  F3C: Single;
  Pad6: array[$40..$4F] of Byte;
  F50: Single;
  Pad7: array[$54..$57] of Byte;
  F58: Single;
  Pad8: array[$5C..$5F] of Byte;
  F60: Single;
  Pad9: array[$64..$67] of Byte;
  F68: Single;
  PadA: array[$6C..$6F] of Byte;
  F70: TVec3;
  PadB: array[$7C..$87] of Byte;
  F88: TVec3;
  PadC: array[$94..$9F] of Byte;
  FA0: Double;
  PadD: array[$A8..$AF] of Byte;
  FB0: Double;
  function dep_00598860(T: Single): TVec3;
  function dep_00597F14: TK;
  function dep_00597E0C: Integer;
  function dep_00597F88: Byte;
  procedure sub_005989A8(D: Double);
end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3;
implementation
procedure TCam.dep_00890D00(const V: TVec3); begin end;
function TC40.dep_00872DBC: Double; begin Result := 0; end;
function TC14.dep_004AFA90(T: Single): TVec3; begin end;
function TX.dep_00598860(T: Single): TVec3; begin end;
function TX.dep_00597F14: TK; begin Result := nil; end;
function TX.dep_00597E0C: Integer; begin Result := 0; end;
function TX.dep_00597F88: Byte; begin Result := 0; end;
function dep_004A2C00(const A, B: TVec3; T: Single): TVec3; begin end;
procedure TX.sub_005989A8(D: Double);
var
  L4, L8, LC: Single;
  L18: Double;
  V24: TVec3;
  K: TK;
begin
  if F20 then
  begin
    if F50 > 0 then
    begin
      L8 := F28 / (F24 / 1000);
      LC := 2 * F3C * F50 / L8;
      L18 := 1;
      if F8 <> nil then begin K := TK(F8.F40); if K <> nil then L18 := TC40(K).dep_00872DBC; end;
      F68 := F68 + D;
      L4 := 1;
      if F68 <= LC then
        L4 := F68 / LC;
      if (F60 - LC <= F68) and (F68 <= F60) then
        L4 := 1 - (F68 - (F60 - LC)) / LC;
      if (F68 > LC) and (F60 - LC > F68) then
        L4 := 1;
      F58 := F8.F40.dep_00872DBC * (D * L8 * L4) * L18 + F58;
      if F50 <> 0 then
        if F58 / F50 >= 0 then
          if F58 / F50 <= 1 then
            case F10 of
              1..3:
                begin
                  V24 := dep_00598860(F58 / F50);
                  F8.F3C.FB4.F44.dep_00890D00(V24);
                end;
              4:
                begin
                  V24 := dep_00598860(1 - F58 / F50);
                  F8.F3C.FB4.F44.dep_00890D00(V24);
                end;
            end;
    end;
  end
  else
  begin
    L18 := FB0 / FA0;
    if F8 <> nil then
    begin
      K := dep_00597F14;
      if K <> nil then
        case K.FB of
          1: L18 := -Cos(Pi * L18) / 2 + 0.5;
          2: L18 := Sqr(L18);
          3: L18 := Sqrt(L18);
        end;
      if (K <> nil) and (F8.F3C <> nil) and (F8.F3C.FB4 <> nil) then
      begin
        if (dep_00597E0C > 0) and (K.F9 = 1) then
        begin
          if dep_00597F88 = 4 then
          begin
            V24 := F14.dep_004AFA90(dep_00597E0C + (1 - L18));
            F8.F3C.FB4.F44.dep_00890D00(V24);
          end
          else
          begin
            V24 := F14.dep_004AFA90(dep_00597E0C + L18 - 1);
            F8.F3C.FB4.F44.dep_00890D00(V24);
          end;
        end
        else if (dep_00597F88 = 4) and (K.F9 = 1) then
        begin
          V24 := F14.dep_004AFA90(1 - L18);
          F8.F3C.FB4.F44.dep_00890D00(V24);
        end
        else
        begin
          V24 := dep_004A2C00(F70, F88, L18);
          F8.F3C.FB4.F44.dep_00890D00(V24);
        end;
      end;
    end;
    L18 := 1;
    if F8 <> nil then begin K := TK(F8.F40); if K <> nil then L18 := TC40(K).dep_00872DBC; end;
    FB0 := D * L18 + FB0;
  end;
end;
end.
