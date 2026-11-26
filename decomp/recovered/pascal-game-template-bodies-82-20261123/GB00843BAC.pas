unit GB00843BAC;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC(P: TObject); virtual;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TX = class(TObject)
  procedure dep_00843E28;
  function dep_00843DE0: TV;
  procedure sub_00843BAC(P: TL);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V4; begin end;
procedure TV.V8; begin end;
procedure TV.VC(P: TObject); begin end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_00843E28; begin end;
function TX.dep_00843DE0: TV; begin Result := nil; end;
procedure TX.sub_00843BAC(P: TL);
var I: Integer; T: TV;
begin
  if P <> nil then begin
    dep_00843E28;
    for I := 0 to P.FC - 1 do
      if P.dep_0089DF30(I) <> nil then begin
        T := dep_00843DE0;
        T.VC(P.dep_0089DF30(I));
      end;
  end;
end;
end.
