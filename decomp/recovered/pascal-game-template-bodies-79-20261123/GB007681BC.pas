unit GB007681BC;
interface
type
PInt = ^Integer;
PStr = ^AnsiString;
TE = class(TObject)
  procedure dep_00863FD0(const A, B: AnsiString);
end;
TR = class(TObject)
  function dep_007B03C0: Integer;
end;
TP = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TR;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad1: array[0..$40-$10-1] of Byte;
  F40: TE;
  Pad2: array[0..$6D-$44-1] of Byte;
  F6D: Boolean;
  procedure sub_007681BC(P: TP);
end;
var dep_008FCB10: PInt;
var dep_008FC410: PStr;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const A, B: AnsiString); begin end;
function TR.dep_007B03C0: Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TV.sub_007681BC(P: TP);
begin
  if not F6D then begin
    dep_008FCB10^ := Integer(P);
    F40.dep_00863FD0('Handle', dep_0040C758(Integer(P)));
  end else begin
    dep_008FCB10^ := P.FAC.dep_007B03C0;
    F40.dep_00863FD0('Handle', dep_0040C758(P.FAC.dep_007B03C0));
  end;
  dep_008FC410^ := FC;
  F40.dep_00863FD0('Name', FC);
end;
end.
