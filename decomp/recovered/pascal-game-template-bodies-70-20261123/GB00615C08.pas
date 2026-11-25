unit GB00615C08;
interface
type
TVec = record X, Y, Z: Single; end;
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
  procedure dep_00897600(const P0: AnsiString; const V: TVec; N: Integer);
end;
TV00615C08 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Boolean;
  FD: Boolean;
  Pad1: array[0..1] of Byte;
  F10: Integer;
  Pad2: array[0..19] of Byte;
  F28: Boolean;
  F29: Boolean;
  Pad3: array[0..1] of Byte;
  F2C: TVec;
  function dep_00615218: AnsiString;
  function sub_00615C08(A: TW0): Boolean;
end;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
procedure TW0.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TW0.dep_00897600(const P0: AnsiString; const V: TVec; N: Integer);
begin end;
function TV00615C08.dep_00615218: AnsiString;
begin Result := ''; end;
function TV00615C08.sub_00615C08(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_008971C4('MMPrimitiveItemName', dep_00615218);
    A.dep_008970B0('Interval', F10);
    A.dep_00896E90('Enabled', FC);
    A.dep_00896E90('AutoDestroy', FD);
    A.dep_00896E90('UpdateDirection', F28);
    A.dep_00896E90('UseCustomDir', F29);
    A.dep_00897600('CustomDir', F2C, 3);
    Result := True;
  end;
end;
end.
