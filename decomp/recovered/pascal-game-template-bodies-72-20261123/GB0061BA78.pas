unit GB0061BA78;
interface
type
TP = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Integer;
  function dep_006057E8: Integer;
  function dep_006050F0: Integer;
  function dep_00605128: Integer;
end;
TL = class(TObject)
  function dep_0060590C(I: Integer): TP;
end;
TV0061BA78 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: Integer;
  F14: Integer;
  function dep_00605C8C: Integer;
  function dep_00605CA0: Integer;
  function dep_00605CCC: Integer;
  function dep_00605CE8: Integer;
  function dep_00605D68: Integer;
  function sub_0061BA78(const Name: AnsiString): Integer;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const Name: AnsiString; var A, B: AnsiString): Integer;
implementation
function TP.dep_006057E8: Integer; begin Result := 0; end;
function TP.dep_006050F0: Integer; begin Result := 0; end;
function TP.dep_00605128: Integer; begin Result := 0; end;
function TL.dep_0060590C(I: Integer): TP; begin Result := nil; end;
function TV0061BA78.dep_00605C8C: Integer; begin Result := 0; end;
function TV0061BA78.dep_00605CA0: Integer; begin Result := 0; end;
function TV0061BA78.dep_00605CCC: Integer; begin Result := 0; end;
function TV0061BA78.dep_00605CE8: Integer; begin Result := 0; end;
function TV0061BA78.dep_00605D68: Integer; begin Result := 0; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const Name: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function TV0061BA78.sub_0061BA78(const Name: AnsiString): Integer;
var S1, S2: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'NextPath') then Result := dep_00605C8C
  else if dep_0040BE30(Name, 'PrevPath') then Result := dep_00605CA0
  else if dep_0040BE30(Name, 'FirstPath') then Result := dep_00605CCC
  else if dep_0040BE30(Name, 'LastPath') then Result := dep_00605CE8
  else if dep_0040BE30(Name, 'PathCount') then Result := dep_00605D68
  else if dep_0040BE30(Name, 'ActivePathIndex') then Result := F14
  else begin
    I := dep_0089B208(Name, S1, S2);
    if dep_0040BE30(S1, 'PathsCurrentNodeIndex') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).F58
    else if dep_0040BE30(S1, 'PathsNodeCount') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).dep_006057E8
    else if dep_0040BE30(S1, 'PathsPrevNode') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).dep_006050F0
    else if dep_0040BE30(S1, 'PathsNextNode') and (I >= 0) and (I < dep_00605D68) then
      Result := FC.dep_0060590C(I).dep_00605128
    else
      Result := 0;
  end;
end;
end.
