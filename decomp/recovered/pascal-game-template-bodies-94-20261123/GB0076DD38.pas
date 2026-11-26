unit GB0076DD38;
interface
type
TB = class(TObject) F4: Integer; F8: Integer; FC: Integer; Pad: array[0..$180-$10-1] of Byte; F180: Integer; end;
TC = class(TB) end;
TCC = class of TC;
TE = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
  procedure dep_00863A54(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2A4-5] of Byte;
  F2A4: Integer;
  Pad1: array[0..$2C0-$2A8-1] of Byte;
  F2C0: TE;
  Pad2: array[0..$370-$2C4-1] of Byte;
  F370: Byte;
  procedure dep_00770E7C(K: Byte; C: TC);
  function dep_007706BC(P: TB): Boolean;
  procedure dep_0076C95C;
  procedure dep_0076CCA4;
  procedure dep_00770EB4;
  procedure sub_0076DD38(P: TB);
end;
var dep_0086724C: TCC;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TE.dep_00863A54(I: Integer); begin end;
procedure TX.dep_00770E7C(K: Byte; C: TC); begin end;
function TX.dep_007706BC(P: TB): Boolean; begin Result := False; end;
procedure TX.dep_0076C95C; begin end;
procedure TX.dep_0076CCA4; begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TX.sub_0076DD38(P: TB);
begin
  if (P is dep_0086724C) and (F2C0 <> nil) then begin
    dep_00770E7C(3, TC(P));
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(TC(P).FC));
    F2C0.dep_00863FD0('Status', 'button');
    F2C0.dep_00863FD0('Press', 'c');
    if dep_007706BC(P) and (F2A4 > 0) then
      F2C0.dep_00863FD0('Double', '1')
    else
      F2C0.dep_00863FD0('Double', '0');
    case F370 of
      1: F2C0.dep_00863FD0('key', 'RButton');
      0: F2C0.dep_00863FD0('key', 'LButton');
      2: F2C0.dep_00863FD0('key', 'MButton');
    end;
    if P.F180 >= 0 then begin
      F2C0.dep_00863A54(P.F180);
      dep_0076C95C;
    end else
      dep_0076CCA4;
    dep_00770EB4;
  end;
end;
end.
