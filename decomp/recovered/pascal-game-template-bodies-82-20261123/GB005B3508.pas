unit GB005B3508;
interface
type
TI = class(TObject)
  F4: TObject;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure Clear; virtual;
  function dep_0089DF30(I: Integer): TI;
end;
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TV;
end;
TL = class(TObject)
  procedure dep_0089E150(P: TP);
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  procedure sub_005B3508(P: TP);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.Clear; begin end;
function TV.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_0089E150(P: TP); begin end;
procedure TX.sub_005B3508(P: TP);
var I: Integer;
begin
  if P <> nil then begin
    for I := P.FC.FC - 1 downto 0 do
      P.FC.dep_0089DF30(I).F4 := nil;
    P.FC.Clear;
    F8.dep_0089E150(P);
  end;
end;
end.
