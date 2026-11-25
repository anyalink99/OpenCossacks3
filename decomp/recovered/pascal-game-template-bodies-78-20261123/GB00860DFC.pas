unit GB00860DFC;
interface
type
TT = record F0: Double; F8: Double; end;
TV00860DFC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Double;
  F18: Double;
  F20: Double;
  F28: Double;
  F30: Byte;
  F31: Boolean;
  Pad1: array[0..$3C-$32-1] of Byte;
  F3C: Integer;
  procedure dep_00860DC0(T: Double);
  procedure sub_00860DFC(const T: TT);
end;
function dep_00872CE4: Pointer;
function dep_00872DBC(P: Pointer): Double;
implementation
procedure TV00860DFC.dep_00860DC0(T: Double); begin end;
function dep_00872CE4: Pointer; begin Result := nil; end;
function dep_00872DBC(P: Pointer): Double; begin Result := 0; end;
procedure TV00860DFC.sub_00860DFC(const T: TT);
begin
  if not F31 then
    case F30 of
      0:
        if (T.F8 >= F10) and (F3C = 0) then
          dep_00860DC0(T.F8);
      1:
        if ((T.F8 >= F10) and (T.F8 <= F18)) or ((F10 = 0) and (F18 = 0)) then
          dep_00860DC0(T.F8);
      2:
        if (((T.F8 >= F10) and (T.F8 <= F18)) or ((F10 = 0) and (F18 = 0))) and (F28 > 0) then
        begin
          F20 := F20 + dep_00872DBC(dep_00872CE4) * (T.F0 * 1000) / F28;
          if F20 > 1 then
          begin
            dep_00860DC0(T.F8);
            F20 := 0;
          end;
        end;
    end;
end;
end.
