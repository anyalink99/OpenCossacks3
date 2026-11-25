unit GB007390F0;
interface
type
TC007C3160 = class(TObject)
  Pad0: array[0..343] of Byte;
  F15C: Boolean;
  function dep_007CA824: Boolean;
  procedure dep_007CBA68(P: Boolean);
end;
TC0084EACC = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Boolean;
end;
TC0080973C = class(TObject)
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
end;
TW007390F0_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TObject;
end;
TW007390F0_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00820BCC(I: Integer): TW007390F0_2;
end;
TV007390F0 = class(TObject)
  function dep_00739BE4(X: Double): TObject;
  procedure sub_007390F0(X: Double);
end;
function dep_0082229C(O: TObject): TW007390F0_1;
implementation
function dep_0082229C(O: TObject): TW007390F0_1;
begin Result := nil; end;
function TC007C3160.dep_007CA824: Boolean;
begin Result := False; end;
procedure TC007C3160.dep_007CBA68(P: Boolean);
begin end;
procedure TC0080973C.V0;
begin end;
procedure TC0080973C.V1;
begin end;
procedure TC0080973C.V2;
begin end;
procedure TC0080973C.V3;
begin end;
procedure TC0080973C.V4;
begin end;
procedure TC0080973C.V5;
begin end;
procedure TC0080973C.V6;
begin end;
procedure TC0080973C.V7;
begin end;
procedure TC0080973C.V8;
begin end;
procedure TC0080973C.V9;
begin end;
procedure TC0080973C.V10;
begin end;
procedure TC0080973C.V11;
begin end;
procedure TC0080973C.V12;
begin end;
procedure TC0080973C.V13;
begin end;
procedure TC0080973C.V14;
begin end;
procedure TC0080973C.V15;
begin end;
procedure TC0080973C.V16;
begin end;
procedure TC0080973C.V17;
begin end;
procedure TC0080973C.V18;
begin end;
procedure TC0080973C.V19;
begin end;
procedure TC0080973C.V20;
begin end;
procedure TC0080973C.V21;
begin end;
procedure TC0080973C.V22;
begin end;
procedure TC0080973C.V23;
begin end;
procedure TC0080973C.V24;
begin end;
procedure TC0080973C.V25;
begin end;
procedure TC0080973C.V26;
begin end;
procedure TC0080973C.V27;
begin end;
procedure TC0080973C.V28;
begin end;
procedure TC0080973C.V29;
begin end;
procedure TC0080973C.V30;
begin end;
procedure TC0080973C.V31;
begin end;
procedure TC0080973C.V32;
begin end;
procedure TC0080973C.V33;
begin end;
procedure TC0080973C.V34;
begin end;
procedure TC0080973C.V35;
begin end;
procedure TC0080973C.V36;
begin end;
procedure TC0080973C.V37;
begin end;
procedure TC0080973C.V38;
begin end;
procedure TC0080973C.V39;
begin end;
procedure TC0080973C.V40;
begin end;
procedure TC0080973C.V41;
begin end;
procedure TC0080973C.V42;
begin end;
function TW007390F0_1.dep_00820BCC(I: Integer): TW007390F0_2;
begin Result := nil; end;
function TV007390F0.dep_00739BE4(X: Double): TObject;
begin Result := nil; end;
procedure TV007390F0.sub_007390F0(X: Double);
var L: TW007390F0_1; I: Integer; O: TC007C3160;
begin
  L := dep_0082229C(dep_00739BE4(X));
  if L <> nil then
    for I := 0 to L.FC - 1 do begin
      if L.dep_00820BCC(I).FC is TC007C3160 then begin
        O := TC007C3160(L.dep_00820BCC(I).FC);
        if O.dep_007CA824 then begin
          TC007C3160(L.dep_00820BCC(I).FC).F15C := False;
          TC007C3160(L.dep_00820BCC(I).FC).dep_007CBA68(True);
        end;
      end else if L.dep_00820BCC(I).FC is TC0084EACC then
        TC0084EACC(L.dep_00820BCC(I).FC).FA4 := False
      else if L.dep_00820BCC(I).FC is TC0080973C then
        TC0080973C(L.dep_00820BCC(I).FC).V42;
    end;
end;
end.
