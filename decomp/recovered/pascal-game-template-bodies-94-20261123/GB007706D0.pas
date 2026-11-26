unit GB007706D0;
interface
type
TSA = array[0..255] of AnsiString;
PSA = ^TSA;
TK = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TE = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TE;
  Pad1: array[0..$330-$2C4-1] of Byte;
  F330: Pointer;
  procedure dep_0076CB54;
  procedure dep_00869E9C(P: TK; B: Byte);
  procedure sub_007706D0(P: TK; B: Byte);
end;
function dep_0040C758(V: Integer): AnsiString;
var
  dep_008FBAE0: PSA;
implementation
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TE.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TX.dep_0076CB54; begin end;
procedure TX.dep_00869E9C(P: TK; B: Byte); begin end;
procedure TX.sub_007706D0(P: TK; B: Byte);
begin
  if (F330 <> nil) and (F2C0 <> nil) then begin
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(P.FC));
    F2C0.dep_00863FD0('Status', dep_008FBAE0^[B]);
    dep_0076CB54;
  end;
  dep_00869E9C(P, B);
end;
end.
