unit GB00745378;
interface
type
TVec = record X, Y, Z: Single; end;
TV4 = record X, Y, Z, W: Single; end;
TN = class(TObject)
  function dep_007C7D48: AnsiString;
  function dep_004CA428: TV4;
  function dep_007CA844: Single;
end;
TC007C3160 = class(TN)
end;
TLs = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TW164 = class(TObject)
  F4: Integer;
  F8: TLs;
  function dep_0075E0F4: Integer;
end;
TW64 = class(TObject)
  Pad0: array[0..$164-5] of Byte;
  F164: TW164;
end;
TT = class(TObject)
  function dep_0080FFE0(A, B: Single): Single;
end;
TW4 = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TW64;
  function dep_007101F8: TT;
end;
TQ = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
end;
TF30 = class(TObject)
  function dep_0074A508(const S: AnsiString): TQ;
end;
TV00745378 = class(TObject)
  F4: TW4;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: TVec;
  F20: AnsiString;
  F24: AnsiString;
  Pad0: array[0..$30-$28-1] of Byte;
  F30: TF30;
  Pad1: array[0..$58-$34-1] of Byte;
  F58: Integer;
  function sub_00745378(Flag: Boolean): Boolean;
end;
function dep_004A6D10(A, B: Integer): Integer;
procedure dep_004A21A0(var A: TVec; const B: TV4);
implementation
function TN.dep_007C7D48: AnsiString; begin end;
function TN.dep_004CA428: TV4; begin end;
function TN.dep_007CA844: Single; begin Result := 0; end;
function TLs.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TW164.dep_0075E0F4: Integer; begin Result := 0; end;
function TT.dep_0080FFE0(A, B: Single): Single; begin Result := 0; end;
function TW4.dep_007101F8: TT; begin Result := nil; end;
function TF30.dep_0074A508(const S: AnsiString): TQ; begin Result := nil; end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
procedure dep_004A21A0(var A: TVec; const B: TV4); begin end;
function TV00745378.sub_00745378(Flag: Boolean): Boolean;
var O: TN; I: Integer; P: TQ;
begin
  Result := False;
  O := nil;
  if F4.F64.F164.dep_0075E0F4 > 0 then
  begin
    for I := 0 to F4.F64.F164.F8.FC - 1 do
      if F4.F64.F164.F8.dep_0089DF30(I) is TC007C3160 then
        O := TN(F4.F64.F164.F8.dep_0089DF30(I));
    if O <> nil then
    begin
      P := F30.dep_0074A508(O.dep_007C7D48);
      if P <> nil then
      begin
        Result := True;
        if P.F30 then
        begin
          F58 := dep_004A6D10(F58 + 1, 2);
          if Flag then
          begin
            F8 := F14.X;
            FC := F14.Y;
            F10 := F14.Z;
            dep_004A21A0(F14, O.dep_004CA428);
            F14.Y := F4.dep_007101F8.dep_0080FFE0(O.dep_004CA428.X, -O.dep_004CA428.Z) + O.dep_007CA844;
            F20 := F24;
            F24 := O.dep_007C7D48;
          end;
        end;
      end;
    end;
  end;
end;
end.
