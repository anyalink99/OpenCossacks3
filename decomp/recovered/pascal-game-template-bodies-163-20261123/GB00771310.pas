unit GB00771310;
interface
type
TQ = class(TObject)
  procedure dep_004CFF0C;
end;
TP = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TQ;
  Pad1: array[0..$350-$60-1] of Byte;
  F350: Double;
  procedure dep_0076CCD4;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TP;
  procedure sub_00771310;
end;
function dep_008CECB0(const S: string): string;
implementation
procedure TQ.dep_004CFF0C; begin end;
procedure TP.dep_0076CCD4; begin end;
function dep_008CECB0(const S: string): string; begin Result := ''; end;
procedure TX.sub_00771310;
begin
  try
    F40.dep_0076CCD4;
    F40.F350 := Frac(F40.F350);
  except
    dep_008CECB0('OnException: ProgressGUI');
    if F40.F5C <> nil then F40.F5C.dep_004CFF0C;
  end;
end;
end.
