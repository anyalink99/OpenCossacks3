unit GB0052D2F0;
// sym: TX.sub_0052D2F0
interface
type
TRec = packed record
  Pad0: array[0..$13] of Byte;
  F14: Pointer;
  Pad1: array[$18..$37] of Byte;
  F38: Byte;
end;
TX = class(TObject)
  function dep_00529208(const R: TRec): Boolean;
  function sub_0052D2F0(P: Pointer): Boolean;
end;
procedure dep_005290BC(var R: TRec);
implementation
procedure dep_005290BC(var R: TRec); begin end;
function TX.dep_00529208(const R: TRec): Boolean; begin Result := False; end;
function TX.sub_0052D2F0(P: Pointer): Boolean;
var R: TRec; RA: Integer absolute R;
begin
  Result := False;
  if P <> nil then begin
    dep_005290BC(R);
    R.F38 := 3;
    R.F14 := P;
    if dep_00529208(R) then Result := True;
  end;
end;
end.
