unit GB00540354;
//SYM TX.sub_00540354
interface
type
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: AnsiString;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure sub_00540354(S: AnsiString);
end;
implementation
procedure TX.sub_00540354(S: AnsiString);
begin
  if FAC <> S then begin
    FAC := S;
    V40;
  end;
end;
end.
