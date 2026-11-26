unit GB005090CC;
interface
type
TV = class(TObject)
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
  procedure V48(A, B: Pointer; C: Integer); virtual;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00509074(I: Integer): TV;
  procedure sub_005090CC(A, B: Pointer; C: Integer);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V4; begin end;
procedure TV.V8; begin end;
procedure TV.VC; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V18; begin end;
procedure TV.V1C; begin end;
procedure TV.V20; begin end;
procedure TV.V24; begin end;
procedure TV.V28; begin end;
procedure TV.V2C; begin end;
procedure TV.V30; begin end;
procedure TV.V34; begin end;
procedure TV.V38; begin end;
procedure TV.V3C; begin end;
procedure TV.V40; begin end;
procedure TV.V44; begin end;
procedure TV.V48(A, B: Pointer; C: Integer); begin end;
function TX.dep_00509074(I: Integer): TV; begin Result := nil; end;
procedure TX.sub_005090CC(A, B: Pointer; C: Integer);
var I: Integer; SA: Pointer absolute Self; AA: Pointer absolute A; BA: Pointer absolute B;
begin
  for I := 0 to FC - 1 do
    dep_00509074(I).V48(A, B, C);
end;
end.
