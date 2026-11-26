unit GB00614818;
interface
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Boolean;
  function dep_0042AD70: AnsiString;
end;
TL = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: Boolean;
  procedure dep_004CC5B4(R: TR);
  function dep_004CC5C8: TL;
  procedure dep_00614EC4;
  procedure dep_00614EA0(O: TObject);
  procedure sub_00614818(R: TR);
end;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TR.dep_0042AD70: AnsiString; begin end;
function TL.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
procedure TX.dep_004CC5B4(R: TR); begin end;
function TX.dep_004CC5C8: TL; begin Result := nil; end;
procedure TX.dep_00614EC4; begin end;
procedure TX.dep_00614EA0(O: TObject); begin end;
procedure TX.sub_00614818(R: TR);
var RA: Pointer absolute R; S: AnsiString; N, I: Integer; O: TObject;
begin
  dep_004CC5B4(R);
  R.dep_0042A020;
  FC := R.dep_0042955C;
  N := R.dep_0042A020;
  dep_00614EC4;
  for I := 0 to N - 1 do begin
    S := R.dep_0042AD70;
    if dep_004CC5C8 <> nil then
      O := dep_004CC5C8.dep_007CCD38(S, True)
    else
      O := nil;
    if O <> nil then
      dep_00614EA0(O);
  end;
end;
end.
