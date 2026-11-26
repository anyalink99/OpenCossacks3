unit GB007CE56C;
interface
type
T44 = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$44-4-1] of Byte;
  F44: T44;
  function dep_0085135C: Single;
end;
TC8 = class(TObject)
  function dep_0082F214(A, B: Integer): TOb;
end;
TM = class(TObject)
  Pad0: array[0..$C8-4-1] of Byte;
  FC8: TC8;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$44-4-1] of Byte;
  F44: T44;
  function sub_007CE56C: Single;
end;
function dep_004A6AA0(V: Single): Integer;
function dep_007101F8(P: Pointer): TM;
var dep_008FC414: ^Pointer;
implementation
function TOb.dep_0085135C: Single; begin end;
function TC8.dep_0082F214(A, B: Integer): TOb; begin end;
function dep_004A6AA0(V: Single): Integer; begin end;
function dep_007101F8(P: Pointer): TM; begin end;
function TX.sub_007CE56C: Single;
var O: TOb;
begin
  O := dep_007101F8(dep_008FC414^).FC8.dep_0082F214(
    dep_004A6AA0(F44.F1C) + dep_007101F8(dep_008FC414^).FD4 div 2,
    dep_004A6AA0(F44.F24) + dep_007101F8(dep_008FC414^).FD8 div 2);
  if O <> nil then
    Result := O.dep_0085135C + O.F44.F20 - F44.F20
  else
    Result := -1;

end;
end.
