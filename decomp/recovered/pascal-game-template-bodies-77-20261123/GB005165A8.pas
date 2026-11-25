unit GB005165A8;
interface
type
TVec = record X, Y, Z, W: Single; end;
TE005165A8 = record F0: Boolean; F4: Integer; F8: TObject; end;
TA005165A8 = array of TE005165A8;
TW005165A8_P = class(TObject)
  function dep_004CA428: TVec;
end;
TW005165A8_3 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TW005165A8_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW005165A8_3;
  function dep_004CC5C8: TW005165A8_P;
end;
TW005165A8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0051706C(I: Integer): TW005165A8_2;
end;
TV005165A8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005165A8_P;
  Pad1: array[0..15] of Byte;
  F20: TW005165A8_1;
  F24: TW005165A8_1;
  Pad2: array[0..31] of Byte;
  F48: Single;
  Pad3: array[0..51] of Byte;
  F80: TA005165A8;
  procedure dep_00516304(I: Integer);
  procedure dep_0051641C(I: Integer; F: Single);
  procedure dep_005161D0(I: Integer);
  procedure sub_005165A8;
end;
function dep_004A396C(const A, B: TVec): Single;
implementation
function dep_004A396C(const A, B: TVec): Single;
begin Result := 0; end;
function TW005165A8_P.dep_004CA428: TVec;
begin end;
function TW005165A8_2.dep_004CC5C8: TW005165A8_P;
begin Result := nil; end;
function TW005165A8_1.dep_0051706C(I: Integer): TW005165A8_2;
begin Result := nil; end;
procedure TV005165A8.dep_00516304(I: Integer);
begin end;
procedure TV005165A8.dep_0051641C(I: Integer; F: Single);
begin end;
procedure TV005165A8.dep_005161D0(I: Integer);
begin end;
procedure TV005165A8.sub_005165A8;
var
  D: Single;
  Best: Single;
  J: Integer;
  I: Integer;
  P: TW005165A8_2;
begin P := P; P := P; P := P; P := P;
  for I := F20.FC - 1 downto 0 do
    dep_00516304(I);
  for I := F24.FC - 1 downto 0 do
    dep_0051641C(I, F48);
  for I := High(F80) downto 0 do begin
    F80[I].F8 := nil;
    Best := 3.4e38;
    if F80[I].F0 then
      for J := F20.FC - 1 downto 1 do begin
        P := F20.dep_0051706C(J);
        if I = P.F18.F14 then begin
          D := dep_004A396C(FC.dep_004CA428, P.dep_004CC5C8.dep_004CA428);
          if D < Best then begin
            F80[I].F8 := P;
            Best := D;
          end;
        end;
      end;
  end;
  for I := F20.FC - 1 downto 0 do
    dep_005161D0(I);
end;
end.
