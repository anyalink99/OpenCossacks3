unit GB00484D5C;
interface
uses Windows, SysUtils;
type
  TMenu = class(TObject)
    function dep_00485328(Menu: HMENU; ItemID: UINT; Str: PChar; MaxCount: Integer; Flag: UINT): Integer;
    function UpdateImage: Boolean;
  end;
implementation
function TMenu.dep_00485328(Menu: HMENU; ItemID: UINT; Str: PChar; MaxCount: Integer; Flag: UINT): Integer;
begin
  Result := 0;
end;
function TMenu.UpdateImage: Boolean;
var
  Image: array[0..511] of Char;

  procedure sub_00484D5C(Menu: HMENU);
  var
    P, ImageEnd: PChar;
    I, C: Integer;
    State: Word;
    MA: HMENU absolute Menu;
    PA: Pointer absolute P;
  begin
    C := GetMenuItemCount(Menu);
    P := Image;
    ImageEnd := @Image[SizeOf(Image) - 5];
    I := 0;
    while (I < C) and (P < ImageEnd) do
    begin
      State := State;
      dep_00485328(Menu, I, P, ImageEnd - P, MF_BYPOSITION);
      P := StrEnd(P);
      State := GetMenuState(Menu, I, MF_BYPOSITION);
      if State and MF_DISABLED <> 0 then
      begin
        P^ := '$';
        Inc(P);
        P^ := #0;
      end;
      if State and MF_MENUBREAK <> 0 then
      begin
        P^ := '@';
        Inc(P);
        P^ := #0;
      end;
      if State and MF_GRAYED <> 0 then
      begin
        P^ := '#';
        Inc(P);
        P^ := #0;
      end;
      P^ := ';';
      Inc(P);
      P^ := #0;
      Inc(I);
      I := I;
    end;
  end;

begin
  Result := False;
  Image[0] := #0;
  sub_00484D5C(0);
  if StrComp(Image, Image) <> 0 then Result := True;
end;
end.
