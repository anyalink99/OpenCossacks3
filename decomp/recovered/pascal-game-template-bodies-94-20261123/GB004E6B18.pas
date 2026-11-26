unit GB004E6B18;
//va=4E6B18
//size=124
//sym=TX.sub_004E6B18
//keep=@TX.sub_004E6B18
//kc=["TC004E73F0"]
interface
type
TC004E73F0 = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: string;
  procedure dep_004EABFC(const S: string);
end;
TX = class(TObject)
  function sub_004E6B18(P: TObject): Boolean;
end;
function dep_004E6818(const A, B, C: string): string;
implementation
procedure TC004E73F0.dep_004EABFC(const S: string); begin end;
function dep_004E6818(const A, B, C: string): string; begin end;
function TX.sub_004E6B18(P: TObject): Boolean;
var S: string; O: TC004E73F0;
begin
  O := P as TC004E73F0;
  S := dep_004E6818('PicFile Image', 'Enter filename', O.F38);
  Result := O.F38 <> S;
  if Result then O.dep_004EABFC(S);
end;
end.
