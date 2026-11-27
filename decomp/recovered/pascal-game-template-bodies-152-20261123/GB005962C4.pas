unit GB005962C4;
interface
type
TAffineVector = array[0..2] of Single;
PAffineVector = ^TAffineVector;
TVector = array[0..3] of Single;
TProgressTimes = record deltaTime, newTime: Double; end;
PProgressTimes = ^TProgressTimes;
TVL = class
  Pad0: Integer;
  F8: Integer;
  procedure dep_004A9C10(const V: TAffineVector);
  procedure dep_004A96E8(I: Integer);
  function dep_004A9D98(I: Integer): TAffineVector;
  procedure dep_004A9E64(I: Integer; const V: TAffineVector);
  property Items[I: Integer]: TAffineVector read dep_004A9D98 write dep_004A9E64; default;
end;
TPt = class
  Pad0: array[0..$23-5] of Byte;
  F23: Boolean;
  F24: Boolean;
  Pad1: array[0..$28-$25-1] of Byte;
  F28: Single;
  F2C: Single;
  Pad2: array[0..$38-$30-1] of Byte;
  F38, F3C, F40, F44, F48, F4C: Single;
  F50: TAffineVector;
  Pad3: array[0..$5E-$5C-1] of Byte;
  F5E: Word;
  F60: Word;
  F62: Word;
  F64: Word;
  Pad4: Word;
  F68: Single;
  F6C: Integer;
  F70: Single;
  F74: TVL;
  F78: TAffineVector;
end;
TPL = class
  function dep_00425DDC: Integer;
  function dep_0059569C(I: Integer): TPt;
end;
TQ = class
  Pad0: array[0..$C-5] of Byte;
  FC: Word;
  Pad1: array[0..$18-$E-1] of Byte;
  F18: TVector;
end;
TQH = class
  F4: TQ;
end;
TM = class
  function dep_00872DBC: Single;
  function dep_00872EC8: Word;
end;
TX005962C4 = class
  Pad0: array[0..$A4-5] of Byte;
  FA4: Boolean;
  Pad1: array[0..$A8-$A5-1] of Byte;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  FB4: Boolean;
  Pad2: array[0..$B8-$B5-1] of Byte;
  FB8: TPL;
  FBC: TQH;
  Pad3: array[0..$C8-$C0-1] of Byte;
  FC8: Double;
  FD0: TAffineVector;
  FDC: TAffineVector;
  procedure sub_005962C4(P: PProgressTimes);
end;
var dep_008FC308: PAffineVector;
function dep_00872CE4: TM;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A36CC(const V: TVector; S: Single): TVector;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector;
procedure dep_004A21A0(var V: TAffineVector; const T: TVector);
function dep_004A2338(const A, B: TAffineVector): TAffineVector;
function dep_004A3308(const V: TAffineVector): TAffineVector;
function dep_004A2504(const A, B: TAffineVector): TAffineVector;
implementation
procedure TVL.dep_004A9C10(const V: TAffineVector); begin end;
procedure TVL.dep_004A96E8(I: Integer); begin end;
function TVL.dep_004A9D98(I: Integer): TAffineVector; begin end;
procedure TVL.dep_004A9E64(I: Integer; const V: TAffineVector); begin end;
function TPL.dep_00425DDC: Integer; begin Result := 0; end;
function TPL.dep_0059569C(I: Integer): TPt; begin Result := nil; end;
function TM.dep_00872DBC: Single; begin Result := 0; end;
function TM.dep_00872EC8: Word; begin Result := 0; end;
function dep_00872CE4: TM; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function dep_004A36CC(const V: TVector; S: Single): TVector; begin end;
function dep_004A368C(const V: TAffineVector; S: Single): TAffineVector; begin end;
procedure dep_004A21A0(var V: TAffineVector; const T: TVector); begin end;
function dep_004A2338(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A3308(const V: TAffineVector): TAffineVector; begin end;
function dep_004A2504(const A, B: TAffineVector): TAffineVector; begin end;
procedure TX005962C4.sub_005962C4(P: PProgressTimes);
var
  Fact: Single;
  Rate: Single;
  InRange, InTime: Boolean;
  I, J: Integer;
  V: TAffineVector;
begin
  while False and (@P = nil) do ;
  if not FA4 then
    Exit;
  FC8 := FC8 + P.deltaTime;
  if dep_00872CE4 <> nil then
    Rate := dep_00872CE4.dep_00872DBC
  else
    Rate := 1;
  for I := 0 to FB8.dep_00425DDC - 1 do
  begin
    InRange := False;
    Fact := 1;
    if FBC.F4 = nil then
      InRange := True
    else if (FB8.dep_0059569C(I).F5E <= FBC.F4.FC) and (FB8.dep_0059569C(I).F60 >= FBC.F4.FC) then
    begin
      InRange := True;
      if FB8.dep_0059569C(I).F24 then
        Fact := dep_004A2B6C(0, 1, (FBC.F4.FC - FB8.dep_0059569C(I).F5E) / (FB8.dep_0059569C(I).F60 - FB8.dep_0059569C(I).F5E));
    end;
    InTime := False;
    if dep_00872CE4 = nil then
      InTime := True
    else if FB8.dep_0059569C(I).F62 <= FB8.dep_0059569C(I).F64 then
    begin
      if (FB8.dep_0059569C(I).F62 <= dep_00872CE4.dep_00872EC8) and (FB8.dep_0059569C(I).F64 >= dep_00872CE4.dep_00872EC8) then
        InTime := True;
    end
    else if (FB8.dep_0059569C(I).F62 <= dep_00872CE4.dep_00872EC8) or (FB8.dep_0059569C(I).F64 >= dep_00872CE4.dep_00872EC8) then
      InTime := True;
    if InTime and InRange then
    begin
      while FB8.dep_0059569C(I).F6C * Fact > FB8.dep_0059569C(I).F74.F8 do
      begin
        V[0] := dep_004A2B6C(FB8.dep_0059569C(I).F38, FB8.dep_0059569C(I).F44, Random);
        V[1] := dep_004A2B6C(FB8.dep_0059569C(I).F3C, FB8.dep_0059569C(I).F48, Random);
        V[2] := dep_004A2B6C(FB8.dep_0059569C(I).F40, FB8.dep_0059569C(I).F4C, Random);
        FB8.dep_0059569C(I).F74.dep_004A9C10(V);
      end;
      while FB8.dep_0059569C(I).F6C * Fact < FB8.dep_0059569C(I).F74.F8 do
        FB8.dep_0059569C(I).F74.dep_004A96E8(FB8.dep_0059569C(I).F74.F8 - 1);
      FB8.dep_0059569C(I).F28 := FB8.dep_0059569C(I).F28 + FB8.dep_0059569C(I).F2C * P.deltaTime * Rate;
      for J := 0 to FB8.dep_0059569C(I).F74.F8 - 1 do
      begin
        if FBC.F4 <> nil then
          if FB8.dep_0059569C(I).F23 then
            dep_004A21A0(V, dep_004A36CC(FBC.F4.F18, P.deltaTime * Rate))
          else
            V := dep_008FC308^;
        V := dep_004A2338(V, dep_004A368C(FB8.dep_0059569C(I).F50, FB8.dep_0059569C(I).F68 * P.deltaTime * Rate));
        FB8.dep_0059569C(I).F78 := dep_004A3308(V);
        FB8.dep_0059569C(I).F74[J] := dep_004A2338(FB8.dep_0059569C(I).F74[J], V);
        if FB4 then
          FB8.dep_0059569C(I).F74[J] := dep_004A2338(FB8.dep_0059569C(I).F74[J], dep_004A368C(dep_004A2504(FD0, FDC), FB8.dep_0059569C(I).F70));
        if (FA8 / 2 < Abs(FB8.dep_0059569C(I).F74[J][0])) or (FAC / 2 < Abs(FB8.dep_0059569C(I).F74[J][1])) or (FB0 / 2 < Abs(FB8.dep_0059569C(I).F74[J][2])) then
        begin
          V[0] := dep_004A2B6C(FB8.dep_0059569C(I).F38, FB8.dep_0059569C(I).F44, Random);
          V[1] := dep_004A2B6C(FB8.dep_0059569C(I).F3C, FB8.dep_0059569C(I).F48, Random);
          V[2] := dep_004A2B6C(FB8.dep_0059569C(I).F40, FB8.dep_0059569C(I).F4C, Random);
          FB8.dep_0059569C(I).F74[J] := V;
        end;
      end;
    end;
  end;
end;

end.
