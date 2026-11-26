unit GB00888FB0;
interface
type
TX = class;
TI = class(TObject)
  procedure dep_00889394(O: TX; B: Boolean);
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TObject;
  Pad1: array[0..$54-$40-1] of Byte;
  F54: TL;
  procedure dep_00890768;
  procedure dep_008890AC(A: Integer);
  destructor Destroy; override;
end;
implementation
procedure TI.dep_00889394(O: TX; B: Boolean); begin end;
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
destructor TP.Destroy; begin end;
procedure TX.dep_00890768; begin end;
procedure TX.dep_008890AC(A: Integer); begin end;
destructor TX.Destroy;
var I: Integer;
begin
  inherited Destroy;
  for I := F54.F8 - 1 downto 0 do
    F54.dep_00424D50(I).dep_00889394(Self, True);
  dep_00890768;
  dep_008890AC(0);
  F3C.Free;
  F54.Free;
end;
end.
