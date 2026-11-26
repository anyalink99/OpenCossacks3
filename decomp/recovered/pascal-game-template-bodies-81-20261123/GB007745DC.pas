unit GB007745DC;
interface
type
TP = class(TObject) public
  FPad: array[0..$3F] of Byte; F44: Integer;
end;
TArr = array[0..0] of TP;
PArr = ^TArr;
TL = class(TObject) public
  F4: Integer; F8: PArr; FC: Integer;
  function dep_0089DF38(P: TP): Integer;
end;
TS = class(TObject) public
  FPad: array[0..$21B] of Byte; F220: TL;
  procedure dep_00774644(I: Integer);
  procedure sub_007745DC(P: TP);
end;
implementation
function TL.dep_0089DF38(P: TP): Integer; begin Result := 0; end;
procedure TS.dep_00774644(I: Integer); begin end;
procedure TS.sub_007745DC(P: TP);
var J: Integer;
begin
  P := P;
  if P = nil then Exit;
  if (P.F44 >= 0) and (P.F44 < F220.FC) and (F220.F8^[P.F44] = P) then dep_00774644(P.F44)
  else begin
    J := F220.dep_0089DF38(P);
    if (J >= 0) and (J < F220.FC) then dep_00774644(J)
    else P.Free;
  end;
end;
end.
