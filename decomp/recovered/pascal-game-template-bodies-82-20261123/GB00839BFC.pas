unit GB00839BFC;
interface
type
TR = class(TObject)
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  FD: Boolean;
  function dep_008394E8(P: TR): Boolean;
  function sub_00839BFC(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.sub_00839BFC(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895DFC(FC, 'DebugShowAxes');
    P.dep_00895DFC(FD, 'DebugShowBoundingBox');
    Result := True;
  end;
end;
end.
