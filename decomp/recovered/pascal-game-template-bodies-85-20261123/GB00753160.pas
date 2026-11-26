unit GB00753160;
interface
type
TA = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: AnsiString;
  procedure dep_00544924;
  procedure dep_00544950(const S: AnsiString; N: Integer);
end;
TB = class(TObject)
  procedure dep_0085121C(const S: AnsiString);
  procedure dep_00851184(const S: AnsiString);
end;
TC = class(TObject)
  procedure dep_0082E5E8(P: TB);
  procedure dep_0082E5DC(P: TA);
  procedure dep_0082E948(const S: AnsiString);
end;
TD = class(TObject)
  procedure dep_00576F9C(P: TC);
  procedure dep_0057734C(const S: AnsiString);
  function dep_00576F90: Integer;
end;
TE = class(TObject)
  procedure dep_00739268(V: Integer);
  property P: Integer write dep_00739268;
end;
TX = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: AnsiString;
  Pad1: array[0..$20-$10-1] of Byte;
  F20: TA;
  F24: AnsiString;
  F28: AnsiString;
  F2C: TB;
  F30: AnsiString;
  F34: AnsiString;
  Pad2: array[0..$48-$38-1] of Byte;
  F48: TC;
  F4C: AnsiString;
  F50: TD;
  F54: AnsiString;
  function dep_0075380C: TE;
  procedure sub_00753160(B: Boolean);
end;
implementation
procedure TA.dep_00544924; begin end;
procedure TA.dep_00544950(const S: AnsiString; N: Integer); begin end;
procedure TB.dep_0085121C(const S: AnsiString); begin end;
procedure TB.dep_00851184(const S: AnsiString); begin end;
procedure TC.dep_0082E5E8(P: TB); begin end;
procedure TC.dep_0082E5DC(P: TA); begin end;
procedure TC.dep_0082E948(const S: AnsiString); begin end;
procedure TD.dep_00576F9C(P: TC); begin end;
procedure TD.dep_0057734C(const S: AnsiString); begin end;
function TD.dep_00576F90: Integer; begin Result := 0; end;
procedure TE.dep_00739268(V: Integer); begin end;
function TX.dep_0075380C: TE; begin Result := nil; end;
procedure TX.sub_00753160(B: Boolean);
begin
  try
    if B then F20.dep_00544924
    else begin
      F20.F24 := FC + F24;
      F20.dep_00544950(FC + F28, 0);
      F2C.dep_0085121C(FC + F34);
      F2C.dep_00851184(FC + F30);
      F48.dep_0082E5E8(F2C);
      F48.dep_0082E5DC(F20);
      F48.dep_0082E948(FC + F4C);
      F50.dep_00576F9C(F48);
      F50.dep_0057734C(FC + F54);
      if dep_0075380C <> nil then dep_0075380C.P := F50.dep_00576F90;
    end;
  except
  end;
end;
end.
