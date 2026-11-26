unit GB008C7114;
interface
type
T4 = class(TObject)
  procedure dep_00864A88(A: Integer);
end;
TOw = class(TObject)
  F4: T4;
end;
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V18(I: Integer): TOw; virtual;
end;
TV = class(TObject)
  Pad0: array[0..$218-4-1] of Byte;
  F218: TS;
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
  function V0C8: Integer; virtual;
  procedure V51; virtual;
  procedure V52; virtual;
  procedure V53; virtual;
  procedure V54; virtual;
  procedure V55; virtual;
  procedure V56; virtual;
  procedure V57; virtual;
  procedure V58; virtual;
  procedure V59; virtual;
  function V0F0: Integer; virtual;
  function dep_0046CD80(I: Integer): Boolean;
end;
TAIXEditor = class(TObject)
  Pad0: array[0..$3CC-4-1] of Byte;
  F3CC: TV;
  Pad1: array[0..$3F8-$3D0-1] of Byte;
  F3F8: TV;
  Pad2: array[0..$504-$3FC-1] of Byte;
  F504: TObject;
  function dep_008C70D8: TOw;
  procedure CheckBoxDebuggerClick(Sender: TObject);
end;
implementation
procedure T4.dep_00864A88(A: Integer); begin end;
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
function TS.V18(I: Integer): TOw; begin Result := nil; end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37; begin end;
procedure TV.V38; begin end;
procedure TV.V39; begin end;
procedure TV.V40; begin end;
procedure TV.V41; begin end;
procedure TV.V42; begin end;
procedure TV.V43; begin end;
procedure TV.V44; begin end;
procedure TV.V45; begin end;
procedure TV.V46; begin end;
procedure TV.V47; begin end;
procedure TV.V48; begin end;
procedure TV.V49; begin end;
procedure TV.V51; begin end;
procedure TV.V52; begin end;
procedure TV.V53; begin end;
procedure TV.V54; begin end;
procedure TV.V55; begin end;
procedure TV.V56; begin end;
procedure TV.V57; begin end;
procedure TV.V58; begin end;
procedure TV.V59; begin end;
function TV.V0C8: Integer; begin Result := 0; end;
function TV.V0F0: Integer; begin Result := 0; end;
function TV.dep_0046CD80(I: Integer): Boolean; begin Result := False; end;
function TAIXEditor.dep_008C70D8: TOw; begin Result := nil; end;
procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject);
var O: TOw; I: Integer;
begin
  if F504 <> nil then
    if F3CC.V0F0 = 0 then
    begin
      O := dep_008C70D8;
      if O <> nil then
        O.F4.dep_00864A88(F3F8.V0C8);
    end
    else
      for I := 0 to F3CC.V0C8 - 1 do
        if F3CC.dep_0046CD80(I) then
        begin
          O := F3CC.F218.V18(I);
          O.F4.dep_00864A88(F3F8.V0C8);
        end;
end;
end.
