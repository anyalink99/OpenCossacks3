unit GB00598138;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPosObj = class(TObject)
  function dep_00890D28: TVec3;
end;
TCC = class(TObject)
  F4: array[0..15] of Integer;
  F44: TPosObj;
end;
TB = class(TObject)
  F4: array[0..15] of Integer;
  F44: TPosObj;
  F48: array[0..26] of Integer;
  FB4: TCC;
end;
TA8 = class(TObject)
  F4: array[0..13] of Integer;
  F3C: TB;
end;
TCurve = class(TObject)
  function dep_004AFA90(T: Single): TVec3;
end;
TP = class(TObject)
  F4: Integer;
  F8: Byte;
  FC: Integer;
  F10, F14: TPosObj;
  F18: Integer;
  F1C: Single;
  F20: Integer;
  F24: Single;
end;
TX = class(TObject)
  F4: Integer;
  F8: TA8;
  FC, F10: Integer;
  F14, F18: TCurve;
  F1C: Integer;
  F20: Boolean;
  F24: Integer;
  F28: Single;
  F2C: Integer;
  F30: Single;
  F34, F38: Integer;
  F3C: Single;
  F40: array of Single;
  F44: array of Single;
  F48: array of Single;
  F4C: array of Single;
  F50, F54: Single;
  F58, F5C: Integer;
  F60, F64: Single;
  F68, F6C: Integer;
  F70, F7C, F88, F94: TVec3;
  FA0, FA8, FB0, FB8: Double;
  function dep_00597FBC: Integer;
  function dep_005986A8: Integer;
  function dep_00598698: Integer;
  function dep_00597F14: TP;
  procedure sub_00598138;
end;
function dep_004A3910(const A, B: TVec3): Single;
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single);
implementation
function TPosObj.dep_00890D28: TVec3; begin end;
function TCurve.dep_004AFA90(T: Single): TVec3; begin end;
function TX.dep_00597FBC: Integer; begin Result := 0; end;
function TX.dep_005986A8: Integer; begin Result := 0; end;
function TX.dep_00598698: Integer; begin Result := 0; end;
function TX.dep_00597F14: TP; begin Result := nil; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure dep_004A22F4(var V: TVec3; X, Y, Z: Single); begin end;
procedure TX.sub_00598138;
var
  I, J: Integer;
  P: TP;
  Q: TB;
begin
  if F20 then
  begin
    if dep_00597FBC > 0 then
    begin
      SetLength(F40, dep_00597FBC - 1);
      SetLength(F44, dep_00597FBC - 1);
    end;
    if dep_005986A8 - dep_00598698 > 0 then
    begin
      SetLength(F48, dep_005986A8 - dep_00598698);
      SetLength(F4C, dep_005986A8 - dep_00598698);
    end;
    for I := 0 to dep_00597FBC - 2 do
    begin
      F40[I] := 0;
      for J := 0 to 15 do
        F40[I] := F40[I] + dep_004A3910(F14.dep_004AFA90(I + J / 16), F14.dep_004AFA90(I + (J + 1) / 16));
    end;
    F50 := 0;
    for I := dep_00598698 to dep_005986A8 - 1 do
      F50 := F50 + F40[I];
    if F50 <> 0 then
    begin
      for I := dep_00598698 to dep_005986A8 - 1 do
        F48[I - dep_00598698] := F40[I] / F50;
    end
    else
      for I := 0 to dep_005986A8 - dep_00598698 - 1 do
        F48[I] := 0;
    for I := 0 to dep_00597FBC - 2 do
    begin
      F44[I] := 0;
      for J := 0 to 15 do
        F44[I] := F44[I] + dep_004A3910(F18.dep_004AFA90(I + J / 16), F18.dep_004AFA90(I + (J + 1) / 16));
    end;
    F54 := 0;
    for I := dep_00598698 to dep_005986A8 - 1 do
      F54 := F54 + F44[I];
    if F54 <> 0 then
    begin
      for I := dep_00598698 to dep_005986A8 - 1 do
        F4C[I - dep_00598698] := F44[I] / F54;
    end
    else
      for I := 0 to dep_005986A8 - dep_00598698 - 1 do
        F4C[I] := 0;
    F60 := (2 * F3C + 1) * F50 / (F28 / (F24 / 1000));
    F64 := (2 * F3C + 1) * F54 / (F30 / (F2C / 1000));
    F58 := 0;
    F5C := 0;
    F68 := 0;
    F6C := 0;
  end
  else
  begin
    FA0 := 0;
    FA8 := 0;
    FB0 := 0;
    FB8 := 0;
    dep_004A22F4(F70, 0, 0, 0);
    dep_004A22F4(F7C, 0, 0, 0);
    dep_004A22F4(F88, 0, 0, 0);
    dep_004A22F4(F94, 0, 0, 0);
    if F8 <> nil then
    begin
      Q := F8.F3C;
      if Q <> nil then
      begin
        F70 := Q.FB4.F44.dep_00890D28;
        F7C := F8.F3C.F44.dep_00890D28;
      end;
    end;
    P := dep_00597F14;
    if P <> nil then
    begin
      F88 := P.F10.dep_00890D28;
      F94 := P.F14.dep_00890D28;
      FA0 := dep_004A3910(F70, F88) * (P.F18 / 1000) / P.F1C;
      if (P.F8 = 3) and (FA0 > 0) then
        FA8 := FA0
      else
        FA8 := dep_004A3910(F7C, F94) * (P.F20 / 1000) / P.F24;
    end;
  end;
end;
end.
