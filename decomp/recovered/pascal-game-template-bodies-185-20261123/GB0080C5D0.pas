unit GB0080C5D0;
interface
type
TC0080973C = class(TObject) end;
TE = class(TObject)
  procedure dep_004EF2AC(P: Pointer);
end;
TR = class(TObject)
  Pad: array[0..$9F-4] of Byte;
  FA0: TE;
  FA4: Integer;
  FA8: AnsiString;
  FAC: Integer;
  Pad2: array[0..$137-$B0] of Byte;
  F138: TObject;
  procedure dep_0080B0CC;
end;
TO1 = class(TObject)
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
  function V27(C: TClass): TR; virtual;
end;
TL = class(TObject)
  procedure dep_0089DD90(R: TR);
end;
TG2 = class(TObject)
  Pad: array[0..$37-4] of Byte;
  F38: Pointer;
end;
TG = class(TObject)
  Pad: array[0..$1B-4] of Byte;
  F1C: TG2;
  F20: Integer;
end;
TX = class(TObject)
  F4: TL;
  F8: TG;
  FC: TO1;
  F10, F14, F18: Integer;
  F1C: Integer;
  function sub_0080C5D0: TR;
end;
implementation
uses SysUtils;
procedure TE.dep_004EF2AC(P: Pointer); begin end;
procedure TR.dep_0080B0CC; begin end;
procedure TO1.V0; begin end; procedure TO1.V1; begin end; procedure TO1.V2; begin end; procedure TO1.V3; begin end;
procedure TO1.V4; begin end; procedure TO1.V5; begin end; procedure TO1.V6; begin end; procedure TO1.V7; begin end;
procedure TO1.V8; begin end; procedure TO1.V9; begin end; procedure TO1.V10; begin end; procedure TO1.V11; begin end;
procedure TO1.V12; begin end; procedure TO1.V13; begin end; procedure TO1.V14; begin end; procedure TO1.V15; begin end;
procedure TO1.V16; begin end; procedure TO1.V17; begin end; procedure TO1.V18; begin end; procedure TO1.V19; begin end;
procedure TO1.V20; begin end; procedure TO1.V21; begin end; procedure TO1.V22; begin end; procedure TO1.V23; begin end;
procedure TO1.V24; begin end; procedure TO1.V25; begin end; procedure TO1.V26; begin end;
function TO1.V27(C: TClass): TR; begin Result := nil; end;
procedure TL.dep_0089DD90(R: TR); begin end;
function TX.sub_0080C5D0: TR;
var O: TO1;
begin
  Self := Self;
  Result := nil;
  O := FC;
  repeat
  if O <> nil then
  begin
    Result := O.V27(TC0080973C);
    if Result <> nil then
    begin
      Result.F138 := Self;
      Result.FA8 := IntToStr(F1C);
      Inc(F1C);
      F4.dep_0089DD90(Result);
      if F8 <> nil then
      begin
        Result.FA0.dep_004EF2AC(F8.F1C.F38);
        Result.FAC := F8.F20;
        Result.dep_0080B0CC;
      end;
    end;
  end;
  until True;
end;
end.
