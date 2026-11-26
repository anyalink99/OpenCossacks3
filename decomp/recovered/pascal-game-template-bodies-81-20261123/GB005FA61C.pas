unit GB005FA61C;
//sym TX.sub_005FA61C
//keep ["TC00443050", "TC004644C8", "TC00465994"]
interface
type
TB = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  function V50: Boolean; virtual;
  function dep_0048BB34: AnsiString;
end;
TC00443050 = class(TB) end;
TC004644C8 = class(TB) end;
TC00465994 = class(TB) end;
TX = class(TObject)
  function dep_005FA828(P: Pointer): TB;
  function sub_005FA61C(P: Pointer): AnsiString;
end;
function dep_0040CBFC(B, UseBoolStrs: Boolean): AnsiString;
implementation
procedure TB.V0; begin end;
procedure TB.V1; begin end;
procedure TB.V2; begin end;
procedure TB.V3; begin end;
procedure TB.V4; begin end;
procedure TB.V5; begin end;
procedure TB.V6; begin end;
procedure TB.V7; begin end;
procedure TB.V8; begin end;
procedure TB.V9; begin end;
procedure TB.V10; begin end;
procedure TB.V11; begin end;
procedure TB.V12; begin end;
procedure TB.V13; begin end;
procedure TB.V14; begin end;
procedure TB.V15; begin end;
procedure TB.V16; begin end;
procedure TB.V17; begin end;
procedure TB.V18; begin end;
procedure TB.V19; begin end;
procedure TB.V20; begin end;
procedure TB.V21; begin end;
procedure TB.V22; begin end;
procedure TB.V23; begin end;
procedure TB.V24; begin end;
procedure TB.V25; begin end;
procedure TB.V26; begin end;
procedure TB.V27; begin end;
procedure TB.V28; begin end;
procedure TB.V29; begin end;
procedure TB.V30; begin end;
procedure TB.V31; begin end;
procedure TB.V32; begin end;
procedure TB.V33; begin end;
procedure TB.V34; begin end;
procedure TB.V35; begin end;
procedure TB.V36; begin end;
procedure TB.V37; begin end;
procedure TB.V38; begin end;
procedure TB.V39; begin end;
procedure TB.V40; begin end;
procedure TB.V41; begin end;
procedure TB.V42; begin end;
procedure TB.V43; begin end;
procedure TB.V44; begin end;
procedure TB.V45; begin end;
procedure TB.V46; begin end;
procedure TB.V47; begin end;
procedure TB.V48; begin end;
procedure TB.V49; begin end;
function TB.V50: Boolean; begin Result := False; end;
function TB.dep_0048BB34: AnsiString; begin end;
function dep_0040CBFC(B, UseBoolStrs: Boolean): AnsiString; begin end;
function TX.dep_005FA828(P: Pointer): TB; begin Result := nil; end;
function TX.sub_005FA61C(P: Pointer): AnsiString;
var O: TB;
begin
  O := dep_005FA828(P);
  if (O <> nil) and (O is TC00443050) then begin
    Result := O.dep_0048BB34;
    Exit;
  end;
  if (O <> nil) and (O is TC004644C8) then
    Result := O.dep_0048BB34
  else if (O <> nil) and (O is TC00465994) then
    Result := dep_0040CBFC(O.V50, True)
  else
    Result := '';
end;
end.
