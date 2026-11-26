unit GB0082E6E0;
interface
type
TE = class(TObject)
  function dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean;
  procedure dep_00895E58(var I: Integer; const N: AnsiString);
end;
TLst = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TItem = class(TE)
  function dep_008959F8(const N: AnsiString): TLst;
end;
TN = class(TObject)
  F4: AnsiString;
  Pad1: array[0..$18-8-1] of Byte;
  F18, F1C: Integer;
  constructor dep_0082E1CC;
  function dep_0082E480(A, B: Integer): Integer;
  procedure dep_0082E32C(I: Integer; P: TObject);
  procedure dep_0082E3AC(I: Integer; P: TObject);
  procedure dep_0082E2C8(I: Integer);
end;
TNC = class of TN;
TDoc = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(N: TN);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TItem;
end;
TDocC = class of TDoc;
TW1 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  function dep_005444F8(const S: AnsiString): TObject;
end;
TW2 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
  function dep_0085127C(const S: AnsiString): TObject;
end;
TV = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TW1;
  F20: TW2;
  procedure dep_0082E540;
  function dep_0082E698(const S: AnsiString): Integer;
  procedure dep_0082E5F4(N: TN);
  procedure dep_0082E570(P: TObject);
  procedure sub_0082E6E0(N: TN);
end;
var dep_00894E68: TDocC; dep_0082D480: TNC;
implementation
function TE.dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean; begin Result := False; end;
procedure TE.dep_00895E58(var I: Integer; const N: AnsiString); begin end;
function TLst.dep_008959B0: Integer; begin Result := 0; end;
function TLst.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
function TItem.dep_008959F8(const N: AnsiString): TLst; begin Result := nil; end;
constructor TN.dep_0082E1CC; begin end;
function TN.dep_0082E480(A, B: Integer): Integer; begin Result := 0; end;
procedure TN.dep_0082E32C(I: Integer; P: TObject); begin end;
procedure TN.dep_0082E3AC(I: Integer; P: TObject); begin end;
procedure TN.dep_0082E2C8(I: Integer); begin end;
constructor TDoc.dep_008986C0; begin end;
procedure TDoc.dep_0089917C(N: TN); begin end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TItem; begin Result := nil; end;
function TW1.dep_005444F8(const S: AnsiString): TObject; begin Result := nil; end;
function TW2.dep_0085127C(const S: AnsiString): TObject; begin Result := nil; end;
procedure TV.dep_0082E540; begin end;
function TV.dep_0082E698(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV.dep_0082E5F4(N: TN); begin end;
procedure TV.dep_0082E570(P: TObject); begin end;
procedure TV.sub_0082E6E0(N: TN);
var Doc: TDoc; Item: TItem; List: TLst; I, J, Idx: Integer; S, S2: AnsiString; E: TE;
begin
  E := E;
  E := E;
  dep_0082E540;
  if N <> nil then begin
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_0089917C(N);
    for I := 0 to Doc.dep_0089909C - 1 do begin
      Item := Doc.dep_008990A4(I);
      if Item.dep_00895F6C(S2, 'SetName') then begin
        S := S2;
        if dep_0082E698(S) <= -1 then begin
          N := dep_0082D480.dep_0082E1CC;
          N.F4 := S;
          N.F18 := F1C.F1C;
          N.F1C := F20.F24;
          List := Item.dep_008959F8('blocks');
          if List <> nil then
            for J := 0 to List.dep_008959B0 - 1 do begin
              E := List.dep_00895D5C(J);
              Idx := N.dep_0082E480(F1C.F1C, F20.F24);
              if Idx >= 0 then begin
                if E.dep_00895F6C(S2, 'TileBlock') then N.dep_0082E32C(Idx, F1C.dep_005444F8(S2));
                if E.dep_00895F6C(S2, 'CliffBlockSet') then N.dep_0082E3AC(Idx, F20.dep_0085127C(S2));
              end;
            end;
          Idx := -1;
          Item.dep_00895E58(Idx, 'DefaultIndex');
          N.dep_0082E2C8(Idx);
          dep_0082E5F4(N);
        end;
      end;
    end;
    Doc.Free;
    dep_0082E570(nil);
  end;
end;
end.
