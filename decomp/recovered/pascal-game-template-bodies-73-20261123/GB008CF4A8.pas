unit GB008CF4A8;
interface
type
TNotifyEv = procedure(Sender: TObject) of object;
TD00481314 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: AnsiString;
  Pad1: array[0..$88-$34-1] of Byte;
  F88: TNotifyEv;
  constructor dep_00481314(AOwner: TObject);
  procedure dep_00483DAC;
  procedure dep_00483520(B: Boolean);
  procedure dep_00483268(const S: AnsiString);
  procedure dep_0048377C(Item: TD00481314);
  procedure dep_0048332C(B: Boolean);
  procedure dep_004832D8(B: Boolean);
end;
TD00481314C = class of TD00481314;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function GetCount: Integer; virtual;
  function dep_00426944(I: Integer): AnsiString;
  function dep_00427568(I: Integer): AnsiString;
end;
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TL = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TI;
end;
TV = class(TObject)
  Pad0: array[0..$324-5] of Byte;
  F324: TD00481314;
  Pad1: array[0..$330-$328-1] of Byte;
  F330: TD00481314;
  Pad2: array[0..$350-$334-1] of Byte;
  F350: TL;
  procedure dep_008CF784(Sender: TObject);
  procedure dep_008CF748(Sender: TObject);
  procedure dep_008CF73C(Sender: TObject);
  procedure dep_008CF95C(Sender: TObject);
  procedure PopupMenuPopup(Sender: TObject);
end;
var dep_0047FDE8: TD00481314C;
var dep_00905C34: TSL;
implementation
constructor TD00481314.dep_00481314(AOwner: TObject); begin end;
procedure TD00481314.dep_00483DAC; begin end;
procedure TD00481314.dep_00483520(B: Boolean); begin end;
procedure TD00481314.dep_00483268(const S: AnsiString); begin end;
procedure TD00481314.dep_0048377C(Item: TD00481314); begin end;
procedure TD00481314.dep_0048332C(B: Boolean); begin end;
procedure TD00481314.dep_004832D8(B: Boolean); begin end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
function TSL.GetCount: Integer; begin Result := 0; end;
function TSL.dep_00426944(I: Integer): AnsiString; begin end;
function TSL.dep_00427568(I: Integer): AnsiString; begin end;
function TL.dep_00863B54: Integer; begin Result := 0; end;
function TL.dep_00863AA0(I: Integer): TI; begin Result := nil; end;
procedure TV.dep_008CF784(Sender: TObject); begin end;
procedure TV.dep_008CF748(Sender: TObject); begin end;
procedure TV.dep_008CF73C(Sender: TObject); begin end;
procedure TV.dep_008CF95C(Sender: TObject); begin end;
procedure TV.PopupMenuPopup(Sender: TObject);
var Parent: TD00481314; I: Integer; Item: TD00481314;
begin
  F324.dep_00483DAC;
  Item := dep_0047FDE8.dep_00481314(nil);
  Item.dep_00483520(True);
  Item.dep_00483268('Edit(modal)...');
  Item.F88 := dep_008CF784;
  F324.dep_0048377C(Item);
  Item := dep_0047FDE8.dep_00481314(nil);
  Item.dep_00483520(False);
  Item.dep_00483268('Edit...');
  Item.F88 := dep_008CF748;
  F324.dep_0048377C(Item);
  Item := dep_0047FDE8.dep_00481314(nil);
  Item.dep_00483268('-');
  Item.F88 := nil;
  F324.dep_0048377C(Item);
  Parent := F324;
  for I := 0 to F350.dep_00863B54 - 1 do begin
    Item := dep_0047FDE8.dep_00481314(nil);
    Item.dep_00483268(F350.dep_00863AA0(I).F8);
    if (Length(Item.F30) = 0) or (Item.F30[1] = '-') then Item.dep_0048332C(False);
    Item.F88 := dep_008CF73C;
    if (Length(Item.F30) > 0) and (Item.F30[1] = '>') then begin
      F324.dep_0048377C(Item);
      Parent := Item;
    end else
      Parent.dep_0048377C(Item);
  end;
  F330.dep_00483DAC;
  for I := 0 to dep_00905C34.GetCount - 1 do begin
    Item := dep_0047FDE8.dep_00481314(nil);
    Item.dep_00483268(dep_00905C34.dep_00426944(I));
    Item.F88 := dep_008CF95C;
    Item.dep_004832D8(dep_00905C34.dep_00427568(I) = '1');
    F330.dep_0048377C(Item);
  end;
end;

end.
