unit GB00822338a;
interface
type
TN = class(TObject)
  procedure dep_0081FAA0(B: Boolean);
  procedure dep_008202A0;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TN;
end;
TL2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Pointer;
  function dep_004C9D90: Integer;
  procedure dep_00822300;
  procedure sub_00822338;
end;
implementation
procedure TN.dep_0081FAA0(B: Boolean); begin end;
procedure TN.dep_008202A0; begin end;
function TL.dep_0089DF30(I: Integer): TN; begin Result := nil; end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
procedure TX.dep_00822300; begin end;
procedure TX.sub_00822338;
var I: Integer;
begin
  if TL2(FC0).FC = dep_004C9D90 then begin
    for I := 0 to TL(FC0).FC - 1 do begin
      TL(FC0).dep_0089DF30(I).dep_0081FAA0(True);
      TL(FC0).dep_0089DF30(I).dep_008202A0;
    end;
  end else
    dep_00822300;
end;
end.
