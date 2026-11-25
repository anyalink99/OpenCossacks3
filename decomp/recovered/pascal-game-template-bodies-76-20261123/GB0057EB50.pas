unit GB0057EB50;
interface
type
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString; P2: Integer): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_008959F8(const P0: AnsiString): TObject;
end;
TX = class(TObject)
  procedure dep_0057DC6C(P: TObject; B: Boolean);
end;
TV = class(TObject)
  Pad0: array[0..$263] of Byte;
  F268: TX; F26C: TX; F270: TX; F274: TX; F278: TX;
  Pad1: array[0..7] of Byte;
  F284: Boolean;
  Pad2: array[0..$1E] of Byte;
  F2A4: Boolean;
  F2A5: Byte;
procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual; 
procedure V34; virtual; procedure V35; virtual; procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual; procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual; procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual; procedure V48; virtual; procedure V49; virtual; procedure V50; virtual; procedure V51; virtual; procedure V52; virtual; procedure V53; virtual; procedure V54; virtual; procedure V55; virtual; procedure V56; virtual; procedure V57; virtual; procedure V58; virtual; procedure V59; virtual; procedure V60; virtual; procedure V61; virtual; procedure V62; virtual; procedure V63; virtual; procedure V64; virtual; procedure V65; virtual; procedure V66; virtual; procedure V67; 
virtual; procedure V68; virtual; procedure V69; virtual; procedure V70; virtual; procedure V71; virtual; procedure V72; virtual; procedure V73; virtual; procedure V74; virtual; procedure V75; virtual; procedure V76; virtual; procedure V77; virtual; procedure V78; virtual; procedure V79; virtual; procedure V80; virtual; procedure V81; virtual; procedure V82; virtual; procedure V83; virtual; procedure V84; virtual; procedure V85; virtual; procedure V86; virtual; procedure V87; virtual; procedure V88; virtual; procedure V89; virtual; procedure V90; virtual; procedure V91; virtual; 
  procedure V92(P: Boolean); virtual;
  procedure dep_0086C244(A: TW0; B: Boolean);
  procedure sub_0057EB50(A: TW0; B: Boolean);
end;
var dep_008F7080: array[0..2] of AnsiString;
function dep_00895358(const A: array of AnsiString; const S: AnsiString): Byte;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString; P2: Integer): AnsiString; begin Result := ''; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean; begin Result := False; end;
function TW0.dep_008959F8(const P0: AnsiString): TObject; begin Result := nil; end;
procedure TX.dep_0057DC6C(P: TObject; B: Boolean); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString): Byte; begin Result := 0; end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end; procedure TV.V4; begin end; procedure TV.V5; begin end; procedure TV.V6; begin end; procedure TV.V7; begin end; procedure TV.V8; begin end; procedure TV.V9; begin end; procedure TV.V10; begin end; procedure TV.V11; begin end; procedure TV.V12; begin end; procedure TV.V13; begin end; procedure TV.V14; begin end; procedure TV.V15; begin end; procedure TV.V16; begin end; procedure TV.V17; begin end; procedure TV.V18; begin end; procedure TV.V19; begin end; procedure TV.V20; begin end; procedure TV.V21; begin end; procedure TV.V22; begin end; procedure TV.V23; begin end; procedure TV.V24; begin end; procedure TV.V25; begin end; procedure TV.V26; begin end; procedure TV.V27; begin end; 
procedure TV.V28; begin end; procedure TV.V29; begin end; procedure TV.V30; begin end; procedure TV.V31; begin end; procedure TV.V32; begin end; procedure TV.V33; begin end; procedure TV.V34; begin end; procedure TV.V35; begin end; procedure TV.V36; begin end; procedure TV.V37; begin end; procedure TV.V38; begin end; procedure TV.V39; begin end; procedure TV.V40; begin end; procedure TV.V41; begin end; procedure TV.V42; begin end; procedure TV.V43; begin end; procedure TV.V44; begin end; procedure TV.V45; begin end; procedure TV.V46; begin end; procedure TV.V47; begin end; procedure TV.V48; begin end; procedure TV.V49; begin end; procedure TV.V50; begin end; procedure TV.V51; begin end; procedure TV.V52; begin end; procedure TV.V53; begin end; procedure TV.V54; begin end; procedure TV.V55; 
begin end; procedure TV.V56; begin end; procedure TV.V57; begin end; procedure TV.V58; begin end; procedure TV.V59; begin end; procedure TV.V60; begin end; procedure TV.V61; begin end; procedure TV.V62; begin end; procedure TV.V63; begin end; procedure TV.V64; begin end; procedure TV.V65; begin end; procedure TV.V66; begin end; procedure TV.V67; begin end; procedure TV.V68; begin end; procedure TV.V69; begin end; procedure TV.V70; begin end; procedure TV.V71; begin end; procedure TV.V72; begin end; procedure TV.V73; begin end; procedure TV.V74; begin end; procedure TV.V75; begin end; procedure TV.V76; begin end; procedure TV.V77; begin end; procedure TV.V78; begin end; procedure TV.V79; begin end; procedure TV.V80; begin end; procedure TV.V81; begin end; procedure TV.V82; begin end; procedure TV.V83; 
begin end; procedure TV.V84; begin end; procedure TV.V85; begin end; procedure TV.V86; begin end; procedure TV.V87; begin end; procedure TV.V88; begin end; procedure TV.V89; begin end; procedure TV.V90; begin end; procedure TV.V91; begin end; 
procedure TV.V92(P: Boolean); begin end;
procedure TV.dep_0086C244(A: TW0; B: Boolean); begin end;
procedure TV.sub_0057EB50(A: TW0; B: Boolean);
begin
  if A <> nil then begin
    if B then begin
      F284 := True;
      F2A5 := 0;
      F2A4 := False;
    end;
    dep_0086C244(A, B);
    V92(A.dep_008967B4('Enable', F284));
    F2A4 := A.dep_008967B4('HoverEnabled', False);
    F2A5 := dep_00895358(dep_008F7080, A.dep_00896BAC('ButtonStyle', '', F2A5));
    F268.dep_0057DC6C(A.dep_008959F8('DownProperty'), B);
    F26C.dep_0057DC6C(A.dep_008959F8('CheckOnProperty'), B);
    F270.dep_0057DC6C(A.dep_008959F8('UpProperty'), B);
    F274.dep_0057DC6C(A.dep_008959F8('DisableProperty'), B);
    F278.dep_0057DC6C(A.dep_008959F8('HoverProperty'), B);
  end;
end;
end.
