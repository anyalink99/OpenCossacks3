unit GB0089F468;
interface
type
TW2F8 = class(TObject)
  Pad0: array[0..$247] of Byte;
  F24C: Integer;
  procedure dep_005EE750(N: Integer);
  procedure dep_005F08D4(ACol, ARow: Integer; const S: AnsiString);
end;
TW314 = class(TObject)
  function dep_00865328: Integer;
  function dep_00865374(I: Integer): AnsiString;
  function dep_008653AC(I: Integer): AnsiString;
end;
TV0089F468 = class(TObject)
  Pad0: array[0..$2F3] of Byte;
  F2F8: TW2F8;
  Pad1: array[0..$17] of Byte;
  F314: TW314;
  procedure sub_0089F468;
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TW2F8.dep_005EE750(N: Integer); begin end;
procedure TW2F8.dep_005F08D4(ACol, ARow: Integer; const S: AnsiString); begin end;
function TW314.dep_00865328: Integer; begin Result := 0; end;
function TW314.dep_00865374(I: Integer): AnsiString; begin end;
function TW314.dep_008653AC(I: Integer): AnsiString; begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;
procedure TV0089F468.sub_0089F468;
var T: TW314; I: Integer;
begin
  T := F314;
  if T <> nil then begin
    F2F8.dep_005EE750(T.dep_00865328 + 2);
    F2F8.dep_005F08D4(1, 0, 'Keys');
    F2F8.dep_005F08D4(2, 0, 'Values');
    F2F8.dep_005F08D4(0, F2F8.F24C - 1, '');
    F2F8.dep_005F08D4(1, F2F8.F24C - 1, '');
    F2F8.dep_005F08D4(2, F2F8.F24C - 1, '');
    for I := 0 to F314.dep_00865328 - 1 do begin
      F2F8.dep_005F08D4(0, I + 1, dep_0040C758(I));
      F2F8.dep_005F08D4(1, I + 1, F314.dep_00865374(I));
      F2F8.dep_005F08D4(2, I + 1, F314.dep_008653AC(I));
    end;
  end;
end;
end.
