unit GB0076CD04;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TW3 = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
  procedure dep_00863A38(A: TObject);
end;
TV0076CD04 = class(TObject)
  Pad0: array[0..$2A0-5] of Byte;
  F2A0: Single;
  F2A4: Single;
  Pad1: array[0..$2C0-$2A8-1] of Byte;
  F2C0: TW3;
  Pad2: array[0..$2E0-$2C4-1] of Byte;
  F2E0: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076CD04(A: Integer; Button: Byte; Shift: TShiftState; X, Y: Integer);
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TW3.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TW3.dep_00863A38(A: TObject); begin end;
function dep_0040C758(I: Integer): AnsiString; begin Result := ''; end;
procedure TV0076CD04.dep_0076C95C; begin end;
procedure TV0076CD04.sub_0076CD04(A: Integer; Button: Byte; Shift: TShiftState; X, Y: Integer);
begin
  if (F2E0 <> nil) and (F2C0 <> nil) then
  begin
    F2A0 := 0;
    F2A4 := 0;
    F2C0.dep_00863FD0('x', dep_0040C758(X));
    F2C0.dep_00863FD0('y', dep_0040C758(Y));
    if ssDouble in Shift then
      F2C0.dep_00863FD0('Double', '1')
    else
      F2C0.dep_00863FD0('Double', '0');
    if A < 0 then
      F2C0.dep_00863FD0('Press', 'd')
    else if A > 0 then
      F2C0.dep_00863FD0('Press', 'u')
    else
      F2C0.dep_00863FD0('Press', 'r');
    case Button of
      1: F2C0.dep_00863FD0('key', 'RButton');
      0: F2C0.dep_00863FD0('key', 'LButton');
      2: F2C0.dep_00863FD0('key', 'MButton');
    end;
    F2C0.dep_00863A38(TObject(F2E0));
    dep_0076C95C;
  end;
end;
end.
