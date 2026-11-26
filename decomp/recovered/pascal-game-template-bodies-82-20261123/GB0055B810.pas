unit GB0055B810;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_0055B740;
end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
end;
TX = class(TObject)
  F4: TL;
  procedure sub_0055B810;
end;
implementation
procedure TI.dep_0055B740; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TL.V0; begin end;
procedure TL.V4; begin end;
procedure TL.V8; begin end;
procedure TL.VC; begin end;
procedure TL.V10; begin end;
procedure TL.V14; begin end;
procedure TL.V18; begin end;
procedure TL.V1C; begin end;
procedure TL.V20; begin end;
procedure TL.V24; begin end;
procedure TL.V28; begin end;
procedure TL.V2C; begin end;
procedure TL.V30; begin end;
procedure TL.V34; begin end;
procedure TL.V38; begin end;
procedure TL.V3C; begin end;
procedure TL.V40; begin end;
procedure TL.V44; begin end;
procedure TL.V48; begin end;
procedure TX.sub_0055B810;
var I: Integer;
begin
  for I := F4.FC - 1 downto 0 do begin
    F4.dep_0089DF30(I).F10 := 0;
    F4.dep_0089DF30(I).dep_0055B740;
  end;
  F4.V48;
end;
end.
