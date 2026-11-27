unit GB004CBD38;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TGL = class(TObject)
  procedure dep_0088F148(B: Byte);
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088F9FC;
end;
TA = record
  Pad0: array[0..$61] of Byte;
  F62: Byte;
  Pad1: Byte;
  F64: TGL;
  F68: TVec3;
end;
T50 = class(TObject)
  Pad0: array[0..$10E] of Byte;
  F113: Boolean;
end;
T5C = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: T50;
end;
TR94 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004CCE50(P: T50; var A: TA): Boolean;
  procedure dep_004CCEF0(P: T50; var A: TA);
end;
TX = class(TObject)
  function dep_004A7E28(const V: TVec3; S: Single): Boolean;
end;
TP = class(TObject)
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
  procedure V22(var R: TVec3); virtual;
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
  procedure V38(var A: TA; B, C: Boolean); virtual;
end;
TV = class(TP)
  Pad0: array[0..$33] of Byte;
  F38: Integer;
  F3C: TS;
  Pad1: array[0..$16] of Byte;
  F54: TS;
  Pad2: array[0..6] of Byte;
  F5C: T5C;
  F60: TObject;
  Pad3: array[0..7] of Byte;
  F6C: Boolean;
  Pad4: array[0..$26] of Byte;
  F94: TR94;
  procedure V22(var R: TVec3); override;
  procedure V38(var A: TA; B, C: Boolean); override;
  function dep_004CA7DC: Single;
  function dep_004CA480: TX;
  procedure dep_004C9F24;
  procedure dep_004C9CEC(var A: TA; W: Word);
  procedure sub_004CBD38(var A: TA);
end;
function dep_004A8448(const A: TVec3; var B: TVec3; const C: TVec3): Boolean;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD7C(P: Integer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TGL.dep_0088F148(B: Byte); begin end;
procedure TGL.dep_0088F0F0(B: Byte); begin end;
procedure TGL.dep_0088F9FC; begin end;
function TR94.dep_004CCE50(P: T50; var A: TA): Boolean; begin Result := False; end;
procedure TR94.dep_004CCEF0(P: T50; var A: TA); begin end;
function TX.dep_004A7E28(const V: TVec3; S: Single): Boolean; begin Result := False; end;
procedure TV.V22(var R: TVec3); begin end;
procedure TV.V38(var A: TA; B, C: Boolean); begin end;
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12; begin end;
procedure TP.V13; begin end;
procedure TP.V14; begin end;
procedure TP.V15; begin end;
procedure TP.V16; begin end;
procedure TP.V17; begin end;
procedure TP.V18; begin end;
procedure TP.V19; begin end;
procedure TP.V20; begin end;
procedure TP.V21; begin end;
procedure TP.V22(var R: TVec3); begin end;
procedure TP.V23; begin end;
procedure TP.V24; begin end;
procedure TP.V25; begin end;
procedure TP.V26; begin end;
procedure TP.V27; begin end;
procedure TP.V28; begin end;
procedure TP.V29; begin end;
procedure TP.V30; begin end;
procedure TP.V31; begin end;
procedure TP.V32; begin end;
procedure TP.V33; begin end;
procedure TP.V34; begin end;
procedure TP.V35; begin end;
procedure TP.V36; begin end;
procedure TP.V37; begin end;
procedure TP.V38(var A: TA; B, C: Boolean); begin end;
function TV.dep_004CA7DC: Single; begin Result := 0; end;
function TV.dep_004CA480: TX; begin Result := nil; end;
procedure TV.dep_004C9F24; begin end;
procedure TV.dep_004C9CEC(var A: TA; W: Word); begin end;
function dep_004A8448(const A: TVec3; var B: TVec3; const C: TVec3): Boolean; begin Result := False; end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD7C(P: Integer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TV.sub_004CBD38(var A: TA);
var B2: Boolean; R1, R2: TVec3; B1: Boolean;
begin
  if A.F62 in [2..3] then begin
    if A.F62 = 2 then begin
      B1 := (e3 in F3C) or dep_004CA480.dep_004A7E28(A.F68, dep_004CA7DC);
      B2 := F60 <> nil;
    end else begin
      V22(R1);
      B1 := (e3 in F3C) or dep_004A8448(R1, R2, A.F68);
      B2 := B1 and (F60 <> nil);
    end;
    if not (B2 or B1) then
      Exit;
  end else begin
    B1 := True;
    B2 := F60 <> nil;
  end;
  dep_004AFDCC;
  if e0 in F54 then
    dep_004C9F24;
  dep_004AFD7C(F38);
  if B1 then begin
    if F6C then
      dep_004C9CEC(A, $CCCC);
    if (F94 <> nil) and (F94.FC > 0) then begin
      if F94.dep_004CCE50(F5C.F50, A) then begin
        if e2 in F3C then begin
          A.F64.dep_0088F148(5);
          V38(A, True, B2);
          A.F64.dep_0088F0F0(5);
        end else
          V38(A, True, B2);
        if e1 in F3C then
          A.F64.dep_0088F9FC;
        F94.dep_004CCEF0(F5C.F50, A);
      end;
    end else begin
      if e2 in F3C then begin
        A.F64.dep_0088F148(5);
        V38(A, True, B2);
        A.F64.dep_0088F0F0(5);
      end else
        V38(A, True, B2);
      if e1 in F3C then
        A.F64.dep_0088F9FC;
    end;
  end else begin
    if (e2 in F3C) and F5C.F50.F113 then begin
      A.F64.dep_0088F148(5);
      V38(A, False, B2);
      A.F64.dep_0088F0F0(5);
    end else
      V38(A, False, B2);
  end;
  dep_004AFDBC;
end;
end.
