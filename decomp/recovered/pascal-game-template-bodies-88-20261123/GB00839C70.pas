unit GB00839C70;
interface
type
TR = class(TObject)
  function dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  FD: Boolean;
  function dep_0083959C(P: TR): Boolean;
  function M0(P: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean; begin Result := False; end;
function TX.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TX.M0(P: TR): Boolean;
var B: Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    if P.dep_00895DFC(B, 'DebugShowAxes') then FC := B;
    if P.dep_00895DFC(B, 'DebugShowBoundingBox') then FD := B;
    Result := True;
  end;
end;
end.
