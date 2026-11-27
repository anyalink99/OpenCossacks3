unit GB0061D878;
interface
type
TVec4 = array[0..3] of Single;
TMat = array[0..3] of TVec4;
PMat = ^TMat;
TPT = record
  F0: Double;
  F8: Double;
end;
TCoord = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
  procedure dep_00890CD0(const V: TVec4);
  procedure dep_00890ACC(const V: TVec4);
end;
TK30 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TVec4;
  F1C: TVec4;
  F2C, F30, F34: Single;
end;
TK = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TK30;
  F34: Boolean;
  procedure dep_0060529C(T: Double);
end;
TKList = class(TObject)
  function dep_0060590C(I: Integer): TK;
end;
TObj = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: PMat;
  Pad1: array[0..$44-$3C-1] of Byte;
  F44: TCoord;
  Pad2: array[0..$50-$48-1] of Byte;
  F50: TCoord;
  procedure dep_004CB1B4(V: Single);
  procedure dep_004CB524(V: Single);
  procedure dep_004CB374(V: Single);
  function dep_004CB5E4: Single;
  function dep_004CB5F4: Single;
  function dep_004CB604: Single;
  procedure dep_004CA110(const M: TMat);
end;
TL0061D878 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TKList;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..$30-$18-1] of Byte;
  F30, F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Single;
  F60, F61, F62, F63: Byte;
  Pad2: array[0..$74-$64-1] of Byte;
  F74, F75, F76, F77: Byte;
  F78: Single;
  function dep_004CC5C8: TObj;
  procedure sub_0061D878(const PT: TPT);
end;
function dep_004A3740(const A, B: TVec4): TVec4;
procedure dep_004A229C(var V: TVec4; const W: TVec4);
implementation
function dep_004A3740(const A, B: TVec4): TVec4; begin Result[0] := 0; end;
procedure dep_004A229C(var V: TVec4; const W: TVec4); begin end;
procedure TCoord.dep_00890CD0(const V: TVec4); begin end;
procedure TCoord.dep_00890ACC(const V: TVec4); begin end;
procedure TK.dep_0060529C(T: Double); begin end;
function TKList.dep_0060590C(I: Integer): TK; begin Result := nil; end;
procedure TObj.dep_004CB1B4(V: Single); begin end;
procedure TObj.dep_004CB524(V: Single); begin end;
procedure TObj.dep_004CB374(V: Single); begin end;
function TObj.dep_004CB5E4: Single; begin Result := 0; end;
function TObj.dep_004CB5F4: Single; begin Result := 0; end;
function TObj.dep_004CB604: Single; begin Result := 0; end;
procedure TObj.dep_004CA110(const M: TMat); begin end;
function TL0061D878.dep_004CC5C8: TObj; begin Result := nil; end;
procedure TL0061D878.sub_0061D878(const PT: TPT);
var
  T: Single;
  M: TMat;
  V: TVec4;
  Obj: TObj;
  K: TK;
begin
  if not (F63 <> 0) then Exit;
  Obj := dep_004CC5C8;
  if Obj = nil then Exit;
  if (F14 >= 0) and FC.dep_0060590C(F14).F34 then
  begin
    K := FC.dep_0060590C(F14);
    K.dep_0060529C(PT.F8);
    if K.F30 <> nil then
    begin
      if F74 = 1 then
        Obj.F44.dep_00890CD0(K.F30.FC)
      else if F74 = 2 then
        Obj.F44.dep_00890ACC(K.F30.FC);
      if F75 = 1 then
        Obj.F50.dep_00890CD0(K.F30.F1C)
      else if F75 = 2 then
        Obj.F50.dep_00890CD0(dep_004A3740(Obj.F50.F1C, K.F30.F1C));
      if F76 = 1 then
      begin
        Obj.dep_004CB1B4(K.F30.F2C);
        Obj.dep_004CB524(K.F30.F30);
        Obj.dep_004CB374(K.F30.F34);
      end
      else if F76 = 2 then
      begin
        Obj.dep_004CB1B4(Obj.dep_004CB5E4 + K.F30.F2C);
        Obj.dep_004CB524(Obj.dep_004CB5F4 + K.F30.F30);
        Obj.dep_004CB374(Obj.dep_004CB604 + K.F30.F34);
      end;
    end;
  end;
  V := Obj.F44.F1C;
  if (F3C <> 0) and (F60 <> 0) then
  begin
    T := F48 * F54 * (PT.F8 + F78);
    if F60 = 1 then
      T := Sin(T) * F3C
    else
      T := Cos(T) * F3C;
    V[0] := V[0] + T;
  end;
  if (F40 <> 0) and (F61 <> 0) then
  begin
    T := F4C * F58 * (PT.F8 + F78);
    if F61 = 1 then
      T := Sin(T) * F40
    else
      T := Cos(T) * F40;
    V[1] := V[1] + T;
  end;
  if (F44 <> 0) and (F62 <> 0) then
  begin
    T := F50 * F5C * (PT.F8 + F78);
    if F62 = 1 then
      T := Sin(T) * F44
    else
      T := Cos(T) * F44;
    V[2] := V[2] + T;
  end;
  if F38 <> 0 then
    Obj.dep_004CB524((PT.F8 + F78) * F38);
  if F34 <> 0 then
    Obj.dep_004CB374((PT.F8 + F78) * F34);
  if F30 <> 0 then
    Obj.dep_004CB1B4((PT.F8 + F78) * F30);
  M := Obj.F38^;
  dep_004A229C(M[3], V);
  Obj.dep_004CA110(M);
end;
end.
