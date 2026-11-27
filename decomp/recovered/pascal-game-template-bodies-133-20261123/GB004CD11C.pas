unit GB004CD11C;
interface
type
TFl = set of 0..7;
TY = class(TObject)
  Pad: array[0..$101-4] of Byte;
  F102: Boolean;
  F103: Byte;
  F104: Boolean;
end;
TA = class(TObject)
  procedure dep_004EF810(P: TY);
  function dep_004EFAFC(P: TY): Boolean;
end;
TX = class;
TQ = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  Pad2: array[0..$5F-$10] of Byte;
  F60: TX;
end;
TXB = class(TObject)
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
  function V19(P: TY): Integer; virtual;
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
  procedure V36(P: TY); virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39(A, B: Integer; P: TY); virtual;
end;
TX = class(TXB)
  Pad: array[0..$3B-4] of Byte;
  F3C: TFl;
  Pad1: array[0..$5B-$3D] of Byte;
  F5C: TQ;
  F60: TQ;
  Pad2: array[0..$9F-$64] of Byte;
  FA0: TA;

  procedure V39(A, B: Integer; P: TY); override;
  procedure sub_004CD11C(P: TY; B1, B2: Boolean);
end;

procedure dep_004AFC7C(A: Integer); stdcall;
implementation
procedure TX.V39(A, B: Integer; P: TY); begin end;
procedure dep_004AFC7C(A: Integer); stdcall; begin end;
procedure TA.dep_004EF810(P: TY); begin end;
function TA.dep_004EFAFC(P: TY): Boolean; begin Result := False; end;
procedure TXB.V0; begin end; procedure TXB.V1; begin end; procedure TXB.V2; begin end; procedure TXB.V3; begin end;
procedure TXB.V4; begin end; procedure TXB.V5; begin end; procedure TXB.V6; begin end; procedure TXB.V7; begin end;
procedure TXB.V8; begin end; procedure TXB.V9; begin end; procedure TXB.V10; begin end; procedure TXB.V11; begin end;
procedure TXB.V12; begin end; procedure TXB.V13; begin end; procedure TXB.V14; begin end; procedure TXB.V15; begin end;
procedure TXB.V16; begin end; procedure TXB.V17; begin end; procedure TXB.V18; begin end;
function TXB.V19(P: TY): Integer; begin Result := 0; end;
procedure TXB.V20; begin end; procedure TXB.V21; begin end; procedure TXB.V22; begin end; procedure TXB.V23; begin end;
procedure TXB.V24; begin end; procedure TXB.V25; begin end; procedure TXB.V26; begin end; procedure TXB.V27; begin end;
procedure TXB.V28; begin end; procedure TXB.V29; begin end; procedure TXB.V30; begin end; procedure TXB.V31; begin end;
procedure TXB.V32; begin end; procedure TXB.V33; begin end; procedure TXB.V34; begin end; procedure TXB.V35; begin end;
procedure TXB.V36(P: TY); begin end; procedure TXB.V37; begin end; procedure TXB.V38; begin end;
procedure TXB.V39(A, B: Integer; P: TY); begin end;
procedure TX.sub_004CD11C(P: TY; B1, B2: Boolean);
begin
  if B1 then
  begin
    if F5C <> nil then
      F5C.F60 := Self;
    if not P.F102 then
    begin
      FA0.dep_004EF810(P);
      repeat
        if (0 in F3C) or P.F104 then
          V36(P)
        else
          dep_004AFC7C(V19(P));
      until not FA0.dep_004EFAFC(P);
    end
    else if (0 in F3C) or P.F104 then
      V36(P)
    else
      dep_004AFC7C(V19(P));
  end;
  if B2 then
    V39(0, F60.FC - 1, P);
end;
end.
