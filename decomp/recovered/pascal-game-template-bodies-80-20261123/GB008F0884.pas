unit GB008F0884;
interface
type
TA30 = class(TObject)
  procedure dep_0057B1C4(A: Integer);
end;
TA = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TA30;
  function dep_0057C964: Byte;
end;
TB = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TA;
  Pad1: array[0..$70-$58-1] of Byte;
  F70: TB;
  F74: Byte;
  Pad2: array[0..$1D0-$75-1] of Byte;
  F1D0: Byte;
  procedure dep_007179A4(A: Byte);
  procedure dep_0071777C;
end;
TMainForm = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TS;
  F300: Integer;
  F304: Boolean;
  Pad1: array[0..$30C-$305-1] of Byte;
  F30C: Integer;
  procedure dep_008F07B0;
  procedure ApplicationEventsActivate(Sender: TObject);
end;
implementation
procedure TA30.dep_0057B1C4(A: Integer); begin end;
function TA.dep_0057C964: Byte; begin Result := 0; end;
procedure TS.dep_007179A4(A: Byte); begin end;
procedure TS.dep_0071777C; begin end;
procedure TMainForm.dep_008F07B0; begin end;
procedure TMainForm.ApplicationEventsActivate(Sender: TObject);
begin
  if (F2FC <> nil) and (F2FC.F54 <> nil) and (F2FC.F74 = 2) and (F30C = 0) and not F304 then begin
    F304 := True;
    if F2FC.F54.dep_0057C964 = 2 then
      F2FC.F54.F30.dep_0057B1C4(F300);
    if F2FC.F70.F40 then
      F2FC.dep_007179A4(F2FC.F1D0);
    F2FC.dep_0071777C;
    F304 := False;
    dep_008F07B0;
  end;
end;
end.
