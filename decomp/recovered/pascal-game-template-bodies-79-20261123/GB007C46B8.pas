unit GB007C46B8;
interface
type
TRec = record Pad: array[0..$61] of Byte; F62: Byte; end;
TArr = array[0..1000] of Pointer;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TQ = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: Integer;
end;
TM = class(TObject)
  function dep_004CCE00(V: Integer; var P: TRec): Boolean;
end;
TV007C46B8 = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: TQ;
  F60: TL;
  F64: Boolean;
  Pad1: array[0..$76-$65-1] of Byte;
  F76: Byte;
  function dep_004C9D90: Integer;
  function dep_004CC458: Boolean;
  function dep_004CC430: TM;
  procedure dep_007C4520(var P: TRec; var B1, B2: Boolean);
  function dep_007C45E4(var P: TRec): Integer;
  procedure sub_007C46B8(var P: TRec);
end;
implementation
function TM.dep_004CCE00(V: Integer; var P: TRec): Boolean; begin Result := False; end;
function TV007C46B8.dep_004C9D90: Integer; begin Result := 0; end;
function TV007C46B8.dep_004CC458: Boolean; begin Result := False; end;
function TV007C46B8.dep_004CC430: TM; begin Result := nil; end;
procedure TV007C46B8.dep_007C4520(var P: TRec; var B1, B2: Boolean); begin end;
function TV007C46B8.dep_007C45E4(var P: TRec): Integer; begin Result := 0; end;
procedure TV007C46B8.sub_007C46B8(var P: TRec);
var Saved: Byte; B1, B2: Boolean; I, N: Integer; C: TV007C46B8;
begin
  Saved := P.F62;
  if F76 <> 0 then P.F62 := F76;
  N := dep_004C9D90 - 1;
  for I := 1 to N do
  begin
    C := TV007C46B8(F60.F8^[I]);
    if C.F64 then
    begin
      C.dep_007C4520(P, B1, B2);
      if B1 then
        if dep_004CC458 then
        begin
          if dep_004CC430.dep_004CCE00(F5C.F50, P) then
{$B+}
            if (C.dep_007C45E4(P) <> -1) and B2 then
{$B-}
              C.sub_007C46B8(P);
        end
        else
{$B+}
          if (C.dep_007C45E4(P) <> -1) and B2 then
{$B-}
            C.sub_007C46B8(P);
    end;
  end;
  P.F62 := Saved;
end;
end.
