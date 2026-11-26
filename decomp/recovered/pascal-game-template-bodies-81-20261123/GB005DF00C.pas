unit GB005DF00C;
//sym TX.sub_005DF00C
{$G+}
interface
uses GC005DF00C;
type
TI = class(TObject)
  function dep_005DED98(P: Integer): WideString;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function dep_005DEF58(P: Integer): Integer;
  function sub_005DF00C(P1, P2: Integer): WideString;
end;
procedure dep_00405B84(var D: WideString; const S: WideString);
implementation
procedure dep_00405B84(var D: WideString; const S: WideString); begin end;
function TI.dep_005DED98(P: Integer): WideString; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.dep_005DEF58(P: Integer): Integer; begin Result := 0; end;
function TX.sub_005DF00C(P1, P2: Integer): WideString;
var I: Integer;
begin
  I := dep_005DEF58(P1);
  if (I >= 0) and (I < F4.FC) then
    Result := F4.dep_0089DF30(I).dep_005DED98(P2)
  else
    Result := dep_008F27EC;
end;
end.
