//sym sub_008CFE94
{$I-}
unit GB008CFE94;
interface
var dep_00905C04: Boolean; dep_00905C05: Boolean; dep_00905C08: Integer; dep_00905C2C: Integer;
  dep_00905A38: TextFile; dep_008FB800: array[0..15] of AnsiString;
procedure dep_008CFCAC;
function dep_00405ADC(var T: TextFile; const S: AnsiString): Pointer;
procedure dep_00403E68(P: Pointer);
procedure dep_00403830(var T: TextFile);
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
procedure sub_008CFE94(A, B: AnsiString);
implementation
procedure dep_008CFCAC; begin end;
function dep_00405ADC(var T: TextFile; const S: AnsiString): Pointer; begin Result := nil; end;
procedure dep_00403E68(P: Pointer); begin end;
procedure dep_00403830(var T: TextFile); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
procedure sub_008CFE94(A, B: AnsiString);
begin
  if dep_00905C04 then begin
    if not dep_00905C05 then dep_008CFCAC;
    if B = '' then
      dep_00403E68(dep_00405ADC(dep_00905A38, dep_0040DDF8('%3d ', [dep_00905C08]) + '|' + dep_008FB800[dep_00905C2C] + A))
    else
      dep_00403E68(dep_00405ADC(dep_00905A38, B + '|' + dep_0040DDF8('%3d ', [dep_00905C08]) + '|' + dep_008FB800[dep_00905C2C] + A));
    dep_00403830(dep_00905A38);
    Inc(dep_00905C08);
  end;
end;
end.
