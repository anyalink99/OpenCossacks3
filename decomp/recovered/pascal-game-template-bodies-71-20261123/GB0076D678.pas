unit GB0076D678;
interface
type
TW1 = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
  procedure dep_00863A38(I: Integer);
end;
TW2 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad0: array[0..2] of Byte;
  F1C: AnsiString;
end;
TV0076D678 = class(TObject)
  Pad0: array[0..671] of Byte;
  F2A4: Integer;
  Pad1: array[0..23] of Byte;
  F2C0: TW1;
  procedure dep_00770690(A: TW2);
  function dep_007706BC(A: TW2): Boolean;
  procedure dep_0076C95C;
  procedure sub_0076D678(A: TW2);
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TW1.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TW1.dep_00863A38(I: Integer); begin end;
procedure TV0076D678.dep_00770690(A: TW2); begin end;
function TV0076D678.dep_007706BC(A: TW2): Boolean; begin Result := False; end;
procedure TV0076D678.dep_0076C95C; begin end;
function dep_0040C758(I: Integer): AnsiString; begin Result := ''; end;
procedure TV0076D678.sub_0076D678(A: TW2);
begin
  if F2C0 <> nil then begin
    case A.F18 of
      1: begin
        dep_00770690(A);
        F2C0.dep_00863FD0('Press', 'd');
      end;
      3: F2C0.dep_00863FD0('Press', 'r');
    else
      F2C0.dep_00863FD0('Press', 'u');
    end;
    if dep_007706BC(A) and (F2A4 > 0) then F2C0.dep_00863FD0('Double', '1')
    else F2C0.dep_00863FD0('Double', '0');
    F2C0.dep_00863FD0('tag', dep_0040C758(A.F14));
    F2C0.dep_00863FD0('Status', 'shortcut');
    F2C0.dep_00863FD0('name', A.F1C);
    F2C0.dep_00863FD0('key', A.F8);
    F2C0.dep_00863A38(A.F10);
    dep_0076C95C;
  end;
end;
end.
