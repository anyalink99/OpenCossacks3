unit GB0075E104;
interface
type
TEn = (k0, k1, k2, k3, k4, k5, k6);
TF4 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TObject;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TV0075E104 = class(TObject)
  F4: TF4;
  Pad0: array[0..10] of Byte;
  F13: Boolean;
  procedure V0; virtual;
  procedure V1(X: TObject); virtual;
  procedure V2(X: TObject); virtual;
  procedure V3; virtual;
  function dep_0075E0B8(X: TObject): Boolean;
  procedure sub_0075E104(L: TL; K: Byte);
end;
procedure dep_00742674(X: TObject);
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TV0075E104.V0; begin end;
procedure TV0075E104.V1(X: TObject); begin end;
procedure TV0075E104.V2(X: TObject); begin end;
procedure TV0075E104.V3; begin end;
function TV0075E104.dep_0075E0B8(X: TObject): Boolean; begin Result := False; end;
procedure dep_00742674(X: TObject); begin end;
procedure TV0075E104.sub_0075E104(L: TL; K: Byte);
var I: Integer;
begin
  case K of
    1, 4:
      begin
        V3;
        for I := 0 to L.FC - 1 do
          V1(L.dep_0089DF30(I));
      end;
    2:
      for I := 0 to L.FC - 1 do
        if dep_0075E0B8(L.dep_0089DF30(I)) then
          V2(L.dep_0089DF30(I))
        else
          V1(L.dep_0089DF30(I));
    3:
      for I := 0 to L.FC - 1 do
        if dep_0075E0B8(L.dep_0089DF30(I)) then
          V2(L.dep_0089DF30(I));
    5:
      for I := 0 to L.FC - 1 do
        V1(L.dep_0089DF30(I));
    6:
      begin
        if F13 and (F4 <> nil) then
          dep_00742674(F4.F68);
        for I := 0 to L.FC - 1 do
          V2(L.dep_0089DF30(I));
      end;
  end;
end;
end.
