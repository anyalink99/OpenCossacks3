unit GB00734250;
interface
type
T30 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): Pointer;
end;
TB = class(TObject)
  Pad0: array[0..$30-4-1] of Byte;
  F30: T30;
end;
T60 = class(TObject)
  function dep_0078F8E4(I: Integer): TB;
end;
T70 = class(TObject)
  Pad0: array[0..$60-4-1] of Byte;
  F60: T60;
end;
PB = ^Pointer;
TS = class(TObject)
  function dep_005B40BC: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$70-4-1] of Byte;
  F70: T70;
  function sub_00734250(S: TS; A: PPointer; B: PB): Boolean;
end;
implementation
function T30.dep_00425DDC: Integer; begin end;
function T30.dep_007C00F0(I: Integer): Pointer; begin end;
function T60.dep_0078F8E4(I: Integer): TB; begin end;
function TS.dep_005B40BC: Byte; begin end;
function TX.sub_00734250(S: TS; A: PPointer; B: PB): Boolean;
var SA: Pointer absolute Self; AA: Pointer absolute A; R: Boolean; RX: Byte absolute R; W, V: Smallint;
begin
  B := B; B := B; B := B;
  S := S; S := S; S := S;
  R := True;
  W := S.dep_005B40BC;
  if W = $FF then
  begin
    A^ := nil;
    B^ := nil;
  end
  else
  begin
    V := S.dep_005B40BC;
    B^ := F70.F60.dep_0078F8E4(W);
    if (B^ <> nil) and (V >= 0) and (TB(B^).F30.dep_00425DDC > V) then
      A^ := TB(B^).F30.dep_007C00F0(V)
    else
      A^ := nil;
  end;
  Result := R;
end;
end.
