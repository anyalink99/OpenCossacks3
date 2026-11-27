unit GB00849258a;
interface
type
TC007C3160 = class(TObject)
  Pad: array[0..$C8-5] of Byte;
  FC8: Pointer;
  function dep_007C7EAC: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$1D-5] of Byte;
  F1D: Boolean;
  function sub_00849258(P: TObject): Boolean;
end;
implementation
function TC007C3160.dep_007C7EAC: Boolean; begin Result := False; end;
function TX.sub_00849258(P: TObject): Boolean;
begin
  Result := True;
  if (P <> nil) and (P is TC007C3160) then begin
    with TC007C3160(P) do
      if (FC8 <> nil) and Self.F1D and not dep_007C7EAC then Result := False;
  end;
end;
end.
