//006BE3A8 103 GB006BE3A8.sub_006BE3A8 @sub_006BE3A8
unit GB006BE3A8;
interface
type
TBuf = record A: array[0..15] of Byte; end;
TRB = record X, Y, Z: Integer; end;
TL = class(TObject)
  function V0(A: TObject): TBuf; virtual;
  class procedure dep_006BCEE0(const Buf: TBuf; const B: TRB);
end;
TD00404544 = class(TL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
var dep_006BCE40: TD00404544C;
procedure sub_006BE3A8(A: TObject; const B: TRB);
implementation
function TL.V0(A: TObject): TBuf; begin end;
class procedure TL.dep_006BCEE0(const Buf: TBuf; const B: TRB); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure sub_006BE3A8(A: TObject; const B: TRB);
var L: TL; Buf: TBuf;
begin
  L := dep_006BCE40.dep_00404544;
  try
    L.dep_006BCEE0(L.V0(A), B);
  finally
    L.Free;
  end;
end;
end.
