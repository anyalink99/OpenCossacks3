unit GB007C5640;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TW3 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TV4;
end;
TW2 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  function dep_00846754(A: Integer): Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TV4;
  F1C: TV4;
  F2C: Boolean;
  F30: Single;
  F34: Single;
  F38: Boolean;
  F3C: Single;
  F40: Single;
  F44: Boolean;
  F48: Single;
  F4C: Single;
end;
TV007C5640 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TW3;
  F4C: TW3;
  Pad1: array[0..$A0-$50-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$C8-$A1-1] of Byte;
  FC8: TW2;
  procedure dep_004CB1B4(A: Single);
  procedure dep_004CB374(A: Single);
  procedure dep_004CB524(A: Single);
  procedure sub_007C5640(P: TP);
end;
function dep_004A6A5C(A: Single): Integer;
implementation
function TW2.dep_00846754(A: Integer): Boolean; begin Result := False; end;
procedure TV007C5640.dep_004CB1B4(A: Single); begin end;
procedure TV007C5640.dep_004CB374(A: Single); begin end;
procedure TV007C5640.dep_004CB524(A: Single); begin end;
function dep_004A6A5C(A: Single): Integer; begin Result := 0; end;
procedure TV007C5640.sub_007C5640(P: TP);
var V: Integer;
begin
  if P <> nil then
    if FC8.dep_00846754(FC8.F44) and FA0 then begin
      F48.F1C := P.FC;
      F4C.F1C := P.F1C;
      if P.F2C then begin
        V := Random(360);
        if P.F34 > 0 then V := V div dep_004A6A5C(P.F34) * dep_004A6A5C(P.F34);
      end else V := dep_004A6A5C(P.F30);
      if V <> 0 then dep_004CB1B4(V);
      if P.F38 then begin
        V := Random(360);
        if P.F40 > 0 then V := V div dep_004A6A5C(P.F40) * dep_004A6A5C(P.F40);
      end else V := dep_004A6A5C(P.F3C);
      if V <> 0 then dep_004CB374(V);
      if P.F44 then begin
        V := Random(360);
        if P.F4C > 0 then V := V div dep_004A6A5C(P.F4C) * dep_004A6A5C(P.F4C);
      end else V := dep_004A6A5C(P.F48);
      if V <> 0 then dep_004CB524(V);
    end;
end;
end.
