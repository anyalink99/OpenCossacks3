unit GB00571E14;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Pointer;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: Integer;
  F18: Integer;
  Pad1: array[0..$328-$1C-1] of Byte;
  F328: Byte;
  F329: Byte;
  procedure v00; virtual;
  procedure v04; virtual;
  procedure v08; virtual;
  procedure v0C; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure dep_18(O: TObject); virtual;
  function sub_00571E14(AOwner: TObject): TX;
end;
function dep_004C3DA0(O: TX; AOwner: TObject): TX;
implementation
procedure TX.v00; begin end; procedure TX.v04; begin end; procedure TX.v08; begin end;
procedure TX.v0C; begin end; procedure TX.v10; begin end; procedure TX.v14; begin end;
procedure TX.dep_18(O: TObject); begin end;
function dep_004C3DA0(O: TX; AOwner: TObject): TX; begin Result := nil; end;
function TX.sub_00571E14(AOwner: TObject): TX;
var O: TX;
begin
  Result := dep_004C3DA0(Self, AOwner);
  if Result <> nil then begin
    O := Result;
    O.F329 := F329; O.F328 := F328; O.F14 := F14; O.F18 := F18;
    repeat Result := Result; if F8 <> nil then O.dep_18(TObject(F8)); until True;
  end;
end;
end.
