unit GB007B3490;
{$G+}
interface
uses GC007B3490;
type
TF14 = class(TObject)
  Pad0: array[4..$3B] of Byte;
  F3C, F40, F44, F48: Integer;
end;
TObjG = class(TObject)
  Pad0: array[4..$13] of Byte;
  F14: TF14;
  Pad1: array[$18..$47] of Byte;
  F48, F54: TVec;
  Pad2: array[$60..$87] of Byte;
  F88, F8C: Single;
end;
TXGroup = class(TObject)
  Pad0: array[4..$47] of Byte;
  F48: TVec;
  function dep_007BEB14(P: TObjG): Single;
  function dep_007B2288: Integer;
  function dep_007B229C(I: Integer): TObjG;
  function sub_007B3490(P: TObjG; R: Single): TObjG;
end;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A31FC(const V: TVec): Extended;
procedure dep_004A328C(var V: TVec);
function dep_004A3C30(const V: TVec; A: Single): TVec;
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_00510414(const A, B, C: TVec; R: Single): Boolean;
implementation
function TXGroup.dep_007BEB14(P: TObjG): Single; begin Result := 0; end;
function TXGroup.dep_007B2288: Integer; begin Result := 0; end;
function TXGroup.dep_007B229C(I: Integer): TObjG; begin Result := nil; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result := A; end;
function dep_004A31FC(const V: TVec): Extended; begin Result := 0; end;
procedure dep_004A328C(var V: TVec); begin end;
function dep_004A3C30(const V: TVec; A: Single): TVec; begin Result := V; end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin Result := V; end;
function dep_00510414(const A, B, C: TVec; R: Single): Boolean; begin Result := False; end;
function TXGroup.sub_007B3490(P: TObjG; R: Single): TObjG;
var D, W, H, D0: Single; I: Integer; Pos, Dir, U, V: TVec;
begin
  Result := nil;
  D0 := dep_007BEB14(P);
  Dir := dep_004A2504(P.F48, F48);
  if dep_004A31FC(Dir) > dep_008F5CC4 then
    dep_004A328C(Dir)
  else
    Dir := dep_008F4A68;
  for I := 0 to dep_007B2288 - 1 do
  begin
    P := dep_007B229C(I);
    D := dep_007BEB14(P);
    if D < D0 then
    begin
      V := P.F54;
      U := dep_004A3C30(V, Pi / 2);
      with P.F14 do
      begin
        W := (F40 - F3C) * P.F88;
        H := (F48 - F44) * P.F8C;
      end;
      Pos := P.F48;
      if dep_00510414(F48, Dir, Pos, R) then
      begin
        Result := P;
        Exit;
      end;
      Pos := dep_004A2338(dep_004A2338(Pos, dep_004A368C(U, W / 2)), dep_004A368C(V, H / 2));
      if dep_00510414(F48, Dir, Pos, R) then
      begin
        Result := P;
        Exit;
      end;
      Pos := dep_004A2504(Pos, dep_004A368C(V, H));
      if dep_00510414(F48, Dir, Pos, R) then
      begin
        Result := P;
        Exit;
      end;
      Pos := dep_004A2504(Pos, dep_004A368C(U, W));
      if dep_00510414(F48, Dir, Pos, R) then
      begin
        Result := P;
        Exit;
      end;
      Pos := dep_004A2338(Pos, dep_004A368C(V, H));
      if dep_00510414(F48, Dir, Pos, R) then
      begin
        Result := P;
        Exit;
      end;
    end;
  end;
end;

end.
