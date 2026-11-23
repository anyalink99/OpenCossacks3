unit GB0076D0BC;
interface
type
TV0076D0BC = class;
TW0076D0BC_1 = class;
TW0076D0BC_2 = class;
TW0076D0BC_3 = class;
TV0076D0BC = class(TObject)
  Pad0: array[0..675] of Byte;
  F2A8: TW0076D0BC_1;
  Pad1: array[0..19] of Byte;
  F2C0: TW0076D0BC_2;
  Pad2: array[0..55] of Byte;
  F2FC: Integer;
  procedure dep_0076C95C;
  procedure sub_0076D0BC(A: Integer; B: Integer);
end;
TW0076D0BC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0076D0BC_3;
  function dep_0040C758: AnsiString;
end;
TW0076D0BC_2 = class(TObject)
  procedure dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00863A38(P0: Integer);
end;
TW0076D0BC_3 = class(TObject)
  function dep_0040C758: AnsiString;
end;
implementation
procedure TV0076D0BC.dep_0076C95C;
begin end;
function TW0076D0BC_1.dep_0040C758: AnsiString;
begin Result := ''; end;
procedure TW0076D0BC_2.dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0076D0BC_2.dep_00863A38(P0: Integer);
begin end;
function TW0076D0BC_3.dep_0040C758: AnsiString;
begin Result := ''; end;
procedure TV0076D0BC.sub_0076D0BC(A: Integer; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  if Pointer(F2A8) = nil then Exit;
  if (F2FC <> 0) and (Pointer(F2C0) <> nil) then begin
L4 := F2A8.dep_0040C758;
F2C0.dep_00863FD0('ElementHandle', L4);
L8 := F2A8.FC.dep_0040C758;
F2C0.dep_00863FD0('tag', L8);
F2C0.dep_00863A38(F2FC);
dep_0076C95C;
end;
  F2A8 := nil;
end;
end.
