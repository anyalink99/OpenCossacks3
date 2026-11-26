unit GB00866CF0;
interface
type
TY = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
end;
TZ = class(TObject)
  Pad0: Integer;
  F8: TY;
end;
function dep_00866C64(P: Pointer): TZ;
function sub_00866CF0(P: Pointer): Pointer;
implementation
function dep_00866C64(P: Pointer): TZ; begin Result := nil; end;
function sub_00866CF0(P: Pointer): Pointer;
begin
  with dep_00866C64(P) do
    if F8 = nil then Result := nil else Result := F8.FC;
end;
end.
