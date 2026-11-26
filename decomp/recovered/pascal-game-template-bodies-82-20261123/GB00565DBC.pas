unit GB00565DBC;
interface
type
TRC = record X: Integer; end;
TEv = procedure of object;
TR = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TEv;
  F28: TEv;
end;
TY = class;
TI = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TY;
  F20: Boolean;
end;
TY = class(TObject)
  function dep_0055E158(O: TI; P: TRC): TR;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$158-5] of Byte;
  F158: TL;
  procedure dep_00565E2C;
  procedure dep_00565E68;
  function sub_00565DBC(I: Integer; P: TRC): TR;
end;
implementation
function TY.dep_0055E158(O: TI; P: TRC): TR; begin Result := nil; end;
procedure TX.dep_00565E2C; begin end;
procedure TX.dep_00565E68; begin end;
function TX.sub_00565DBC(I: Integer; P: TRC): TR;
var It: TI;
begin
  Result := nil;
  if (I >= 0) and (I < F158.FC) then begin
    It := F158.F8^[I];
    if It.F20 and (It.F1C <> nil) then begin
        Result := It.F1C.dep_0055E158(It, P);
        Result.F28 := dep_00565E68;
        Result.F20 := dep_00565E2C;
    end;
  end;
end;
end.
