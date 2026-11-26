unit GB008221B0;
//sym TX.sub_008221B0
interface
type
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad1: array[0..$B8-$AC-1] of Byte;
  FB8: Single;
  function sub_008221B0(I: Integer): Single;
end;
implementation
function TX.sub_008221B0(I: Integer): Single;
begin
  Result := I * FB8 + FB8 * 0.5 - (FA8 div 2 * FB8 + FA8 mod 2 * 0.5 * FB8);
end;
end.
