unit GB0074B6C0;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: array of array of TObject;
  function dep_0074B05C: Integer;
  function dep_0074B068: Integer;
  destructor Destroy; override;
end;
var dep_0074907C: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
destructor TP.Destroy; begin end;
function TX.dep_0074B05C: Integer; begin Result := 0; end;
function TX.dep_0074B068: Integer; begin Result := 0; end;
destructor TX.Destroy;
var I, J: Integer;
begin
  for I := dep_0074B05C - 1 downto 0 do
    for J := dep_0074B068 - 1 downto 0 do
      if (I < Length(FC)) and (J < Length(FC[I])) then
        FC[I][J].Free;
  dep_00406E7C(Pointer(FC), dep_0074907C);
  inherited Destroy;
end;
end.
