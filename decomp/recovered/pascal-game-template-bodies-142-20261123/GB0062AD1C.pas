unit GB0062AD1C;
interface
{$G+}
uses GC0062AD1C;
type
TObj = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObj;
end;
TA = class(TObject)
  function dep_0080C874(const S: AnsiString): TObject;
end;
TB = class(TObject)
  function dep_00828528(UID: Integer): TObj;
end;
TC = class(TObject)
  function dep_0078F998(const P, C: AnsiString): TObj;
end;
TItem = class(TObject)
  F4: Single;
end;
TNode = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_008959F8(const Name: AnsiString): TNode;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TNode;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Extended;
end;
TL0062AD1C = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure SetName(const S: AnsiString); virtual;
  procedure dep_0062B6B4;
  function dep_0062B5DC(O: TObject): TItem;
  function sub_0062AD1C(Node: TNode): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TObj.dep_007CCD38(const S: AnsiString; B: Boolean): TObj; begin Result := nil; end;
function TA.dep_0080C874(const S: AnsiString): TObject; begin Result := nil; end;
function TB.dep_00828528(UID: Integer): TObj; begin Result := nil; end;
function TC.dep_0078F998(const P, C: AnsiString): TObj; begin Result := nil; end;
function TNode.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TNode.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TNode.dep_008959F8(const Name: AnsiString): TNode; begin Result := nil; end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TNode; begin Result := nil; end;
function TNode.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNode.dep_00896B1C(const Name: AnsiString; Def: Single): Extended; begin Result := 0; end;
procedure TL0062AD1C.V0; begin end;
procedure TL0062AD1C.V1; begin end;
procedure TL0062AD1C.V2; begin end;
procedure TL0062AD1C.SetName(const S: AnsiString); begin end;
procedure TL0062AD1C.dep_0062B6B4; begin end;
function TL0062AD1C.dep_0062B5DC(O: TObject): TItem; begin Result := nil; end;
function TL0062AD1C.sub_0062AD1C(Node: TNode): Boolean;
var
  I: Integer;
  List: TNode;
  A: TA;
  B: TB;
  C: TC;
  S1, S2: AnsiString;
  Parent: Boolean;
  Obj, Root: TObj;
  UID, RUID: Integer;
  OP, OC, RP, RC: AnsiString;
  Item: TItem;
  Tmp: TObject;
begin
  Result := False;
  if Node <> nil then
  begin
    SetName(Node.dep_00896BAC('Name', F8));
    if dep_008FA508 <> nil then
    begin
      A := TA(dep_008FA508.dep_00710220);
      B := TB(dep_008FA508.dep_00710238);
      C := TC(dep_008FA508.F60);
    end
    else
    begin
      A := nil;
      B := nil;
      C := nil;
    end;
    F10 := Node.dep_008967B4('CleanOnDestroy', F10);
    List := Node.dep_008959F8('DestroyList');
    if List <> nil then
    begin
      dep_0062B6B4;
      for I := 0 to List.dep_008959B0 - 1 do
      begin
        Item := nil;
        Node := List.dep_00895D5C(I);
        S1 := Node.dep_00896BAC('ClassName', '');
        if dep_0040BE30(S1, 'TXGameObject') then
        begin
          Obj := nil;
          Root := nil;
          Parent := Node.dep_008967B4('Parent', False);
          UID := Node.dep_00896A8C('ObjectUID', 0);
          OP := Node.dep_00896BAC('ObjectPlayer', '');
          OC := Node.dep_00896BAC('ObjectCustom', '');
          RUID := Node.dep_00896A8C('RootUID', 0);
          RP := Node.dep_00896BAC('RootPlayer', '');
          RC := Node.dep_00896BAC('RootCustom', '');
          if B <> nil then
          begin
            if Parent then
            begin
              if UID > 0 then
                Obj := B.dep_00828528(UID);
              if (Obj = nil) and (C <> nil) then
                Obj := C.dep_0078F998(OP, OC);
            end
            else
            begin
              if RUID > 0 then
                Root := B.dep_00828528(RUID);
              if (Root = nil) and (C <> nil) then
                Root := C.dep_0078F998(RP, RC);
              if Root <> nil then
                Obj := Root.dep_007CCD38(OC, True);
            end;
          end;
          if Obj <> nil then
            Item := dep_0062B5DC(Obj);
        end
        else if dep_0040BE30(S1, 'TXDecal') then
        begin
          S2 := Node.dep_00896BAC('Name', '');
          if (A <> nil) and (S2 <> '') then
          begin
            Tmp := A.dep_0080C874(S2);
            if Tmp <> nil then
              Item := dep_0062B5DC(Tmp);
          end;
        end;
        if Item <> nil then
          Item.F4 := Node.dep_00896B1C('Delay', 0);
      end;
    end;
    Result := True;
  end;
end;
end.
