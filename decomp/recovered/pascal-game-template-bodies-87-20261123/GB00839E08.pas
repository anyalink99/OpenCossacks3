unit GB00839E08;
interface
type
TR = class(TObject)
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_00895E58(var I: Integer; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  function dep_008394E8(P: TR): Boolean;
  function sub_00839E08(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TR.dep_00895E58(var I: Integer; const N: AnsiString); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.sub_00839E08(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895DFC(FC, 'VisibleAtDesignTime');
    P.dep_00895E58(F10, 'DesignPriority');
    Result := True;
  end;
end;
end.
