unit GB0088D00C;
interface
type
TV0088D00C = class;
TW0088D00C_1 = class;
TV0088D00C = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  FF8: AnsiString;
  FFC: TW0088D00C_1;
  procedure sub_0088D00C(A: Integer);
end;
TW0088D00C_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
implementation
procedure TV0088D00C.sub_0088D00C(A: Integer);
begin
  if FF4 = 0 then Exit;
  if Pointer(A) = Pointer(FFC) then Exit;
  FFC := TW0088D00C_1(A);
  if FFC <> nil then begin
FF8 := FFC.F10;
end else begin
FF8 := '';
end;
end;
end.
