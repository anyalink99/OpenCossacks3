unit GB0051D4BC;
interface
type
T68 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  function V17(P, Q: Integer; B: Boolean): TObject; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: T68;
  procedure dep_005203B8(O: TObject);
  function sub_0051D4BC(P, Q: Integer; B: Boolean): TObject;
end;
implementation
procedure TX.dep_005203B8(O: TObject); begin end;
function TX.sub_0051D4BC(P, Q: Integer; B: Boolean): TObject;
begin
  Result := F68.V17(P, Q, B);
  if Result <> nil then dep_005203B8(Result);
end;
end.
