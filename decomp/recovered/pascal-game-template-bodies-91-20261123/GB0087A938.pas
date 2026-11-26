unit GB0087A938;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TRec = record
  F0: Integer;
  F4, F8, FC, F10, F14, F18, F1C: Single;
  F20: Double;
  F28, F2C, F30, F34: Single;
  F38, F48, F58: TVec4;
  F68, F6C: Single;
  F70: Double;
  F78, F7C: Single;
end;
TL = class(TObject)
  function dep_00879BB8(var R: TRec): Boolean;
  procedure dep_00879A7C(var R: TRec);
  function dep_00879BE8(var R: TRec): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
  Pad1: array[0..214] of Byte;
  FF0: Single;
  Pad2: array[0..11] of Byte;
  F100: Single;
  Pad3: array[0..19] of Byte;
  F118: TL;
  function dep_0087B1C0(var R: TRec): Single;
  procedure sub_0087A938;
end;
function dep_004A6E64(A, B, C: Single): Single;
function dep_004A6410(A, B: Single): Single;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function TL.dep_00879BB8(var R: TRec): Boolean; begin Result := False; end;
procedure TL.dep_00879A7C(var R: TRec); begin end;
function TL.dep_00879BE8(var R: TRec): Boolean; begin Result := False; end;
function TX.dep_0087B1C0(var R: TRec): Single; begin Result := 0; end;
function dep_004A6E64(A, B, C: Single): Single; begin Result := 0; end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
procedure TX.sub_0087A938;
var V: Single; R: TRec;
begin
  with R do begin
    if not Self.F18 then Exit;
    if not Self.F118.dep_00879BB8(R) then Exit;
    repeat
      V := Self.dep_0087B1C0(R);
      if F8 >= V then begin
        F28 := F28 - F78;
        F4 := F4 + F10;
        F8 := F8 + F20 + F1C - Sqr(F20) * (Self.FF0 + F68);
        FC := FC + F18;
      end else
        F28 := F28 - F78;
      F38 := dep_004A2DB0(F48, F58, dep_004A6410(dep_004A6E64(1 - F28, 0, 1), Self.F100));
      F20 := F20 + F70;
      Self.F118.dep_00879A7C(R);
    until not Self.F118.dep_00879BE8(R);
  end;
end;
end.
