unit GB00511358;
interface
type
  TEv = procedure(var R: Single; A, B: Single) of object;
  TV2 = record X, Y: Single; end;
  TL = class(TObject)
    procedure dep_00890E94(I: Integer; V: Single);
  end;
  TE0 = class(TObject)
    procedure dep_00425D38;
    procedure dep_00890FD0(X, Y, Z: Single);
    function dep_00890F54: TL;
  end;
  TA0 = class(TObject)
    Pad0: array[0..$E0-5] of Byte;
    FE0: TE0;
  end;
  TX = class(TObject)
    Pad0: array[0..$A0-5] of Byte;
    FA0: TA0;
    Pad1: array[0..$A8-$A4-1] of Byte;
    FA8: TEv;
    FB0, FB8, FC0, FC8: TV2;
    FD0: Boolean;
    procedure dep_00511554(var R: Single; A, B: Single);
    procedure sub_00511358;
  end;
implementation
procedure TL.dep_00890E94(I: Integer; V: Single); begin end;
procedure TE0.dep_00425D38; begin end;
procedure TE0.dep_00890FD0(X, Y, Z: Single); begin end;
function TE0.dep_00890F54: TL; begin Result := nil; end;
procedure TX.dep_00511554(var R: Single; A, B: Single); begin end;
procedure TX.sub_00511358;
var
  R: Single;
  M: TEv;
  L: TL;

  procedure dep_005111A0(var A, B: TV2);
  begin
    R := A.X;
    R := R + B.X + FB0.X;
  end;

begin
  if Assigned(FA8) then
    M := FA8
  else
    M := dep_00511554;
  FA0.FE0.dep_00425D38;
  if not FD0 then
  begin
    M(R, FC8.X, FC8.Y);
    FA0.FE0.dep_00890FD0(FB0.X, FB0.Y, R);
    FA0.FE0.dep_00890FD0(FB8.X, FB8.Y, R);
    FA0.FE0.dep_00890FD0(FC8.X, FC8.Y, R);
    FA0.FE0.dep_00890FD0(FC0.X, FC0.Y, R);
    FA0.FE0.dep_00890FD0(FB0.X, FB0.Y, R);
  end
  else
  begin
    dep_005111A0(FB0, FB8);
    dep_005111A0(FB8, FC8);
    dep_005111A0(FC8, FC0);
    dep_005111A0(FC0, FB0);
    L := FA0.FE0.dep_00890F54;
    while False and (@L = nil) do ;
    L.dep_00890E94(0, FB0.X);
    L.dep_00890E94(1, FB0.Y);
    M(R, FB0.X, FB0.Y);
    L.dep_00890E94(2, R);
  end;
end;

end.
