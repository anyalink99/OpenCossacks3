unit GB00820058;
interface
type
TP = class;
TF1 = function(A, B: TP; S: Single): Boolean;
TF2 = function(A, B: TP): Boolean;
TArrP = array[0..0] of TP;
PArrP = ^TArrP;
TLst = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArrP;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
  procedure dep_0089E038(O: TObject);
  procedure dep_0089DD90(O: TObject);
end;
TW = class(TObject)
  Pad0: array[0..$1B7] of Byte;
  F1BC: Integer;
  procedure dep_008284EC(A, B: Integer);
  procedure dep_008284E4(A, B: Integer);
end;
TN = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArrP;
  FC: Integer;
  Pad1: array[0..$B] of Byte;
  F1C: TW;
  Pad2: array[0..$B] of Byte;
  F2C: Integer;
end;
TArrN = array[0..0] of TN;
PPtrs = ^TPtrs;
TPtrs = array[0..0] of Pointer;
PObjs = ^TObjs;
TObjs = array[0..0] of TObject;
PArrN = ^TArrN;
TLstN = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArrN;
  FC: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$88] of Byte;
  F8D: Boolean;
  procedure dep_0082C86C(A: Integer);
  procedure dep_0082CF18;
end;
TP = class(TObject)
  F4: TW;
  F8: TLstN;
  FC: Integer;
  Pad0: array[0..$17] of Byte;
  F28: Boolean;
  Pad1: array[0..2] of Byte;
  F2C: TLst;
  F30: Byte;
  Pad2: Byte;
  F32: Byte;
  Pad3: array[0..$1C] of Byte;
  F50: Single;
  Pad4: array[0..$1B] of Byte;
  F70: TQ;
  F74: Integer;
  F78: Integer;
  procedure sub_00820058;
end;
var
  dep_008FA6B4: array[0..1] of array[0..1] of TF2;
  dep_008FA6C4: array[0..1] of array[0..1] of TF2;
  dep_008FA6D4: array[0..1] of array[0..1] of TF1;
  dep_008FA6E4: array[0..1] of array[0..1] of TF1;
implementation
procedure TLst.dep_0089DE54(I: Integer); begin end;
procedure TLst.dep_0089E038(O: TObject); begin end;
procedure TLst.dep_0089DD90(O: TObject); begin end;
procedure TW.dep_008284EC(A, B: Integer); begin end;
procedure TW.dep_008284E4(A, B: Integer); begin end;
procedure TQ.dep_0082C86C(A: Integer); begin end;
procedure TQ.dep_0082CF18; begin end;
{$R-}
procedure TP.sub_00820058;
var I, J: Integer; O: TP; N: TN; B: Boolean;
begin
  Inc(F4.F1BC);
  for I := F2C.FC - 1 downto 0 do begin
    O := F2C.F8^[I];
    O.F74 := F4.F1BC;
    if (F32 = 1) or (O.F32 = 1) then
      B := dep_008FA6E4[F30][O.F30](Self, O, F50 + O.F50)
    else
      B := dep_008FA6D4[F30][O.F30](Self, O, F50 + O.F50);
    if not B then begin
      F2C.dep_0089DE54(I);
      O.F2C.dep_0089E038(Self);
      if O.F78 > F78 then
        F4.dep_008284EC(O.FC, FC)
      else
        F4.dep_008284EC(FC, O.FC);
    end else if (F70 <> nil) and (O.F70 <> nil) then
      F70.dep_0082C86C(O.FC);
  end;
  for I := F8.FC - 1 downto 0 do begin
    N := F8.F8^[I];
    if N.F2C > 1 then
      for J := N.FC - 1 downto 0 do
        if N.F8^[J].F28 and (PObjs(N.F8)^[J] <> Self) and (N.F8^[J].F74 <> N.F1C.F1BC) then begin
          O := N.F8^[J];
          O.F74 := N.F1C.F1BC;
          if (F32 = 1) or (O.F32 = 1) then
            B := dep_008FA6C4[F30][O.F30](Self, O)
          else
            B := dep_008FA6B4[F30][O.F30](Self, O);
          if B then begin
            F2C.dep_0089DD90(O);
            O.F2C.dep_0089DD90(Self);
            if O.F78 > F78 then
              N.F1C.dep_008284E4(O.FC, FC)
            else
              N.F1C.dep_008284E4(FC, O.FC);
            if (F70 <> nil) and (O.F70 <> nil) then
              F70.dep_0082C86C(O.FC);
          end;
        end;
  end;
  if (F70 <> nil) and F70.F8D then
    F70.dep_0082CF18;
end;
end.
