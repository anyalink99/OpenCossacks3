unit GB00573038;
interface
type
TL = class;
TN = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895E58(var V: Integer; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  procedure dep_008960F4(L: TL; const Name: AnsiString; X: Integer);
end;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: AnsiString; virtual;
end;
TD00404544 = TL;
TD00404544C = class of TD00404544;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TN);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TObjX = class(TObject)
  procedure dep_00863EB8(O: TObject);
end;
TObj34 = class(TObject)
  procedure dep_00573F78(const S: AnsiString);
end;
TItem = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  F10, F14: AnsiString;
  F18: Integer;
  F1C: Boolean;
  Pad1: array[$1D..$1F] of Byte;
  F20, F24: TObjX;
  F28, F29: Boolean;
  Pad2: array[$2A..$2B] of Byte;
  F2C, F30: Integer;
  F34: TObj34;
end;
TX1C = class(TObject)
  function dep_0056A838(const S: AnsiString): TObject;
end;
TV = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TX1C;
  procedure sub_00573038(A: TN);
  procedure dep_00425D38;
  function dep_00572EC0: TItem;
end;
var dep_00894E68: TD008986C0C;
  dep_004229D8: TD00404544C;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00895E58(var V: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_008960F4(L: TL; const Name: AnsiString; X: Integer); begin end;
procedure TD00404544.V0; begin end;
procedure TD00404544.V1; begin end;
procedure TD00404544.V2; begin end;
procedure TD00404544.V3; begin end;
procedure TD00404544.V4; begin end;
procedure TD00404544.V5; begin end;
procedure TD00404544.V6; begin end;
function TL.V7: AnsiString; begin Result := ''; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TN); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TObjX.dep_00863EB8(O: TObject); begin end;
procedure TObj34.dep_00573F78(const S: AnsiString); begin end;
function TX1C.dep_0056A838(const S: AnsiString): TObject; begin Result := nil; end;
procedure TV.dep_00425D38; begin end;
function TV.dep_00572EC0: TItem; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TV.sub_00573038(A: TN);
var S: AnsiString; I, V: Integer; B: Boolean; L: TL; Doc: TD008986C0; Item: TItem;
begin
  if A <> nil then begin
    dep_00425D38;
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_0089917C(A);
    L := dep_004229D8.Create;
    for I := 0 to Doc.dep_0089909C - 1 do begin
      A := Doc.dep_008990A4(I);
      Item := dep_00572EC0;
      if A.dep_00895F6C(S, 'Name') then Item.F10 := S;
      if A.dep_00895E58(V, 'Priority') then Item.F18 := V;
      if A.dep_00895DFC(B, 'Enabled') then Item.F1C := B;
      A.dep_008960F4(L, 'Description', 0);
      Item.F14 := L.V7;
      if A.dep_00895F6C(S, 'GlobalStateMachine.LoadFromFile') and (F1C <> nil) then
        Item.F20.dep_00863EB8(F1C.dep_0056A838(S));
      if A.dep_00895F6C(S, 'GroupsStateMachine.LoadFromFile') and (F1C <> nil) then
        Item.F24.dep_00863EB8(F1C.dep_0056A838(S));
      if A.dep_00895F6C(S, 'ObjectCollection.LoadFromFile') and dep_004C3618(S) then
        Item.F34.dep_00573F78(S);
      if A.dep_00895DFC(B, 'GlobalStateMachineEnabled') then Item.F28 := B;
      if A.dep_00895DFC(B, 'GroupsStateMachineEnabled') then Item.F29 := B;
      if A.dep_00895E58(V, 'GlobalStateMachineInterval') then Item.F2C := V;
      if A.dep_00895E58(V, 'GroupsStateMachineInterval') then Item.F30 := V;
      if A.dep_00895E58(V, 'Tag') then Item.FC := V else Item.FC := 0;
    end;
    L.Destroy;
    Doc.Destroy;
  end;
end;
end.
