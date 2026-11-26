unit GB005B7528;
//va=5B7528
//size=296
//sym=TX.sub_005B7528
//keep=@TX.sub_005B7528
interface
type
TRec = record A, B, C, D: Integer; end;
TP = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TObject;
  function dep_005AB6B0: TRec;
end;
TC = class(TObject)
  procedure dep_005B4544(K: Integer);
end;
TL = class(TObject)
  procedure dep_0089E038(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  F1C: Byte;
  procedure V0; virtual;
  procedure V1(O: TObject); virtual;
  function dep_005B72C0: Boolean;
  procedure dep_005B5CA8(B: Boolean);
  procedure dep_005B58A4(B: Boolean);
  function dep_005BAB04(I: Integer): TObject;
  procedure dep_005BA194(C: TC; O: TObject; A, B: Integer);
  procedure sub_005B7528(D: Integer; P: TP);
end;
function dep_008CE8D0(const S: string): string;
function dep_005B3D08: TC;
procedure dep_005B3D2C(C: TC);
implementation
function TP.dep_005AB6B0: TRec; begin end;
procedure TC.dep_005B4544(K: Integer); begin end;
procedure TL.dep_0089E038(O: TObject); begin end;
procedure TX.V0; begin end;
procedure TX.V1(O: TObject); begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
procedure TX.dep_005B5CA8(B: Boolean); begin end;
procedure TX.dep_005B58A4(B: Boolean); begin end;
function TX.dep_005BAB04(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_005BA194(C: TC; O: TObject; A, B: Integer); begin end;
function dep_008CE8D0(const S: string): string; begin end;
function dep_005B3D08: TC; begin Result := nil; end;
procedure dep_005B3D2C(C: TC); begin end;
procedure TX.sub_005B7528(D: Integer; P: TP);
var O: TObject; C: TC; S: string; R: TRec;
begin
  S := dep_008CE8D0('TXLan.OnSocketDisconnect');
  P.F48.Free;
  P.F48 := nil;
  C := nil;
  if dep_005B72C0 then
    dep_005B5CA8(False)
  else if F1C in [2..3] then
  begin
    R := P.dep_005AB6B0;
    O := dep_005BAB04(R.B);
    if O <> nil then
    begin
      try
        C := dep_005B3D08;
        C.dep_005B4544($67);
        dep_005BA194(C, O, 0, 0);
        F18.dep_0089E038(O);
      finally
        dep_005B3D2C(C);
      end;
      V1(O);
      O.Free;
    end;
  end
  else
    dep_005B58A4(False);
end;
end.
