unit GB0076E1E0;
//va=76E1E0
//size=242
//sym=TX.sub_0076E1E0
//keep=@TX.sub_0076E1E0
//kc=["TC0086724C"]
interface
type
TC0086724C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$180-$10-1] of Byte;
  F180: Integer;
end;
TH = class(TObject)
  procedure dep_00863FD0(const N, V: string);
  procedure dep_00863A54(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TH;
  procedure dep_00770E7C(K: Byte; O: TC0086724C);
  procedure dep_0076C95C;
  procedure dep_0076D1A0;
  procedure dep_00770EB4;
  procedure sub_0076E1E0(P: TObject);
end;
function dep_0040C758(I: Integer): string;
implementation
procedure TH.dep_00863FD0(const N, V: string); begin end;
procedure TH.dep_00863A54(I: Integer); begin end;
procedure TX.dep_00770E7C(K: Byte; O: TC0086724C); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.dep_0076D1A0; begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(I: Integer): string; begin end;
procedure TX.sub_0076E1E0(P: TObject);
var O: TC0086724C;
begin
  P := P;
  if (P is TC0086724C) and (F2C0 <> nil) then
  begin
    O := TC0086724C(P);
    dep_00770E7C(10, O);
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(O.FC));
    F2C0.dep_00863FD0('Status', 'select');
    if O.F180 >= 0 then
    begin
      F2C0.dep_00863A54(O.F180);
      dep_0076C95C;
    end
    else
      dep_0076D1A0;
    dep_00770EB4;
  end;
end;
end.
