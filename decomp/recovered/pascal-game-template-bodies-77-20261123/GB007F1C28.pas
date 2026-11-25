unit GB007F1C28;
interface
type
TA = class(TObject)
  Pad: array[0..$B4-4-1] of Byte;
  FB4: Integer;
  Pad1: array[0..$BC-$B8-1] of Byte;
  FBC: Integer;
  Pad2: array[0..$F0-$C0-1] of Byte;
  FF0: Integer;
  function dep_0056A5A0: AnsiString;
end;
TC007C3160 = class(TObject)
  Pad: array[0..$A4-4-1] of Byte;
  FA4: TA;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$35-4-1] of Byte;
  F35: Boolean;
  Pad1: array[0..$38-$36-1] of Byte;
  F38: AnsiString; F3C: Integer; F40: Integer; F44: Integer;
  function dep_004CC5C8: TObject;
  function sub_007F1C28: Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TA.dep_0056A5A0: AnsiString; begin end;
function TC007C3160.dep_007C770C: Integer; begin Result := 0; end;
function TC007C3160.dep_007C76EC: Integer; begin Result := 0; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007F1C28: Boolean;
var O: TC007C3160;
begin
  if dep_004CC5C8 is TC007C3160 then
  begin
    O := TC007C3160(dep_004CC5C8);
    Result := (O.dep_007C770C > O.dep_007C76EC)
      and (not F35 or (O.FA4.FBC = -1))
      and ((F38 = '') or dep_0040BE30(O.FA4.dep_0056A5A0, F38))
      and ((F3C = -1) or (F3C = O.FA4.FF0))
      and ((F40 = -1) or (O.FA4.FB4 >= F40))
      and ((F44 = -1) or (O.FA4.FB4 <= F44));
  end
  else
    Result := False;
end;
end.
