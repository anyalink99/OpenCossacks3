{$H+,I-,R-,O+,W-}
unit GB00484D5C_VRV1;
interface
uses Windows, SysUtils, Classes;
type
  TMenuItem = class(TComponent);
  TMenu = class(TComponent)
  private
    FBiDiMode: TBiDiMode;
    FItems: TMenuItem;
    FWindowHandle: HWND;
    FMenuImage: string;
  protected
    function dep_00485328(Menu: HMENU; ItemID: UINT; Str: PChar;
      MaxCount: Integer; Flag: UINT): Integer;
    function dep_00484788: HMENU; virtual;
  public
    function UpdateImage: Boolean;
    property Handle: HMENU read dep_00484788;
  end;
function dep_00408A6C(hMenu: HMENU): Integer; stdcall;
function dep_00408A8C(hMenu: HMENU; uId, uFlags: UINT): UINT; stdcall;
function dep_0040D6A8(const Str: PChar): PChar;
implementation
function dep_00408A6C(hMenu: HMENU): Integer; stdcall;
begin
end;
function dep_00408A8C(hMenu: HMENU; uId, uFlags: UINT): UINT; stdcall;
begin
end;
function dep_0040D6A8(const Str: PChar): PChar;
begin
end;
function TMenu.dep_00485328(Menu: HMENU; ItemID: UINT; Str: PChar;
  MaxCount: Integer; Flag: UINT): Integer;
begin
end;
function TMenu.dep_00484788: HMENU;
begin
end;
function TMenu.UpdateImage: Boolean;
var
  Image: array[0..511] of Char;

  procedure BuildImage(Menu: HMENU);
  var
    P, ImageEnd: PChar;
    I, C: Integer;
    State: Word;
  begin
    C := dep_00408A6C(Menu);
    P := Image;
    ImageEnd := @Image[SizeOf(Image) - 5];
    I := 0;
    while (I < C) and (P < ImageEnd) do
    begin
      dep_00485328(Menu, I, P, ImageEnd - P, MF_BYPOSITION);
      P := dep_0040D6A8(P);
      State := dep_00408A8C(Menu, I, MF_BYPOSITION);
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
    end;
  end;

begin
  Result := False;
  Image[0] := #0;
  if FWindowHandle <> 0 then BuildImage(Handle);
  if (FMenuImage = '') or (StrComp(PChar(FMenuImage), Image) <> 0) then
  begin
    Result := True;
    FMenuImage := Image;
  end;
end;
end.
