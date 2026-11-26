unit GB0072DA28;
//sym TX.sub_0072DA28
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
end;
TL = class(TObject)
  procedure dep_0089917C(N: TN);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0 = class(TL) constructor dep_008986C0; end;
TD008986C0C = class of TD008986C0;
TQ = class(TObject)
  procedure dep_0072D858(N: TN);
end;
TX = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  procedure V19; virtual;
  function dep_0072D9A8: TQ;
  procedure dep_0072DABC;
  procedure sub_0072DA28(S: TN);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
procedure TL.dep_0089917C(N: TN); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TQ.dep_0072D858(N: TN); begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12; begin end; procedure TX.V13; begin end; procedure TX.V14; begin end; procedure TX.V15; begin end;
procedure TX.V16; begin end; procedure TX.V17; begin end; procedure TX.V18; begin end;
procedure TX.V19; begin end;
function TX.dep_0072D9A8: TQ; begin Result := nil; end;
procedure TX.dep_0072DABC; begin end;
procedure TX.sub_0072DA28(S: TN);
var L: TL; I: Integer;
begin
  if S <> nil then begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(S);
    V19;
    for I := 0 to L.dep_0089909C - 1 do begin
      S := L.dep_008990A4(I);
      S := S.dep_008959F8('SmoothTiles');
      dep_0072D9A8.dep_0072D858(S);
    end;
    dep_0072DABC;
    L.Free;
  end;
end;
end.
