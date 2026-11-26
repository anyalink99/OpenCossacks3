unit GB00850804;
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TObject;
  procedure dep_00424BF0(I: Integer);
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: TObject;
  F20: Integer;
  F24: TObject;
  destructor Destroy; override;
end;
implementation
function TP.dep_00424D50(I: Integer): TObject; begin Result := nil; end;
procedure TP.dep_00424BF0(I: Integer); begin end;
destructor TP.Destroy; begin end;
destructor TX.Destroy;
var I: Integer; O: TObject;
begin
  for I := F8 - 1 downto 0 do begin
    O := dep_00424D50(I);
    dep_00424BF0(I);
    O.Free;
  end;
  F24.Destroy;
  F1C.Destroy;
  inherited Destroy;
end;
end.
