unit GB0051D694b;
interface
type
TS = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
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
  function V38(A, B, C: Integer; V: Variant): TObject; virtual;
end;
TX = class(TObject)
  Pad: array[4..$67] of Byte;
  F68: TS;
  procedure dep_005203D0(O: TObject);
  function sub_0051D694(A, B, C: Integer; V: Variant): TObject;
end;
implementation
procedure TS.V00; begin end; procedure TS.V04; begin end; procedure TS.V08; begin end; procedure TS.V0C; begin end;
procedure TS.V10; begin end; procedure TS.V14; begin end; procedure TS.V18; begin end; procedure TS.V1C; begin end;
procedure TS.V20; begin end; procedure TS.V24; begin end; procedure TS.V28; begin end; procedure TS.V2C; begin end;
procedure TS.V30; begin end; procedure TS.V34; begin end;
function TS.V38(A, B, C: Integer; V: Variant): TObject; begin Result := nil; end;
procedure TX.dep_005203D0(O: TObject); begin end;
function TX.sub_0051D694(A, B, C: Integer; V: Variant): TObject;
begin
  while False and (@B = nil) do ;
  Result := F68.V38(A, B, C, V);
  if Result <> nil then dep_005203D0(Result);
end;
end.
