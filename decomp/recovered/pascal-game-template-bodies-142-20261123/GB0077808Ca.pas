unit GB0077808Ca;
interface
type
TD = class(TObject)
  function dep_004ED140: Boolean;
end;
TC = class(TObject)
  Pad0: array[0..$169-5] of Byte;
  F169: Boolean;
  Pad1: array[0..$16C-$16A-1] of Byte;
  F16C: TObject;
end;
TB = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TC;
end;
TA = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TB;
end;
TX = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TA;
  F104: Boolean;
  function sub_0077808C: Boolean;
end;
function dep_004EF158(O: TObject): TD;
implementation
function TD.dep_004ED140: Boolean; begin Result := False; end;
function dep_004EF158(O: TObject): TD; begin Result := nil; end;
function TX.sub_0077808C: Boolean;
begin
  with F100 do
    Result := Self.F104 and (FB4.FCC.F169 or not dep_004EF158(FB4.FCC.F16C).dep_004ED140);
end;
end.
