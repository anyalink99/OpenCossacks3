unit GB0076C9C0;
interface
type
TW2 = class(TObject)
  function dep_004D1860: Integer;
  function dep_004D1868: Integer;
end;
TW1 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TW2;
end;
TB = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual; procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual;
procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual; 
  procedure V44(A: Integer); virtual;
  procedure V45(A: Integer); virtual;
end;
TW3 = class(TObject)
  procedure dep_00863A38(A: TObject);
end;
TV0076C9C0 = class(TB)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TW1;
  Pad1: array[0..$A8-$60-1] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad2: array[0..$2A0-$B0-1] of Byte;
  F2A0: Single;
  F2A4: Single;
  F2A8: Single;
  F2AC: Single;
  F2B0: TB;
  F2B4: TB;
  F2B8: TB;
  Pad3: array[0..$2C0-$2BC-1] of Byte;
  F2C0: TW3;
  F2C4: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076C9C0;
end;
implementation
function TW2.dep_004D1860: Integer; begin Result := 0; end;
function TW2.dep_004D1868: Integer; begin Result := 0; end;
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
procedure TB.V44(A: Integer); begin end;
procedure TB.V45(A: Integer); begin end;
procedure TW3.dep_00863A38(A: TObject); begin end;
procedure TV0076C9C0.dep_0076C95C; begin end;
procedure TV0076C9C0.sub_0076C9C0;
begin
  if (F5C <> nil) and (F5C.F50 <> nil) then
  begin
    V44(F5C.F50.dep_004D1860);
    V45(F5C.F50.dep_004D1868);
  end;
  F2B0.V44(FA8);
  F2B0.V45(FAC);
  F2B4.V44(FA8);
  F2B4.V45(FAC);
  F2B8.V44(FA8);
  F2B8.V45(FAC);
  F2A8 := 0;
  F2A0 := 0;
  F2A4 := 0;
  F2AC := 0;
  if (F2C4 <> nil) and (F2C0 <> nil) then
  begin
    F2C0.dep_00863A38(TObject(F2C4));
    dep_0076C95C;
  end;
end;
end.
