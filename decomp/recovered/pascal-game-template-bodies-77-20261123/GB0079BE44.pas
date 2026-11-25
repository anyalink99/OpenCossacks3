unit GB0079BE44;
interface
type
TVec = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..199] of Byte;
  FE8: TVec;
  function dep_00791F04(X: Integer): Single;
  function dep_00791F28: Single;
end;
TL = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TE;
end;
TV0079BE44 = class(TObject)
  F4: Single;
  Pad0: array[0..7] of Byte;
  F10: TVec;
  Pad1: array[0..3] of Byte;
  F20: Single;
  Pad2: array[0..15] of Byte;
  F34: TL;
  function sub_0079BE44(const P: TVec; U: Integer; Key: Integer): TVec;
end;
function dep_004A368C(const V: TVec; S: Single): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_0050E688(const A, B, C: TVec): TVec;
function dep_004A3910(const A, B: TVec): Single;
implementation
function TE.dep_00791F04(X: Integer): Single; begin Result := 0; end;
function TE.dep_00791F28: Single; begin Result := 0; end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
function dep_004A368C(const V: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_0050E688(const A, B, C: TVec): TVec; begin Result.X := 0; end;
function dep_004A3910(const A, B: TVec): Single; begin Result := 0; end;
function TV0079BE44.sub_0079BE44(const P: TVec; U: Integer; Key: Integer): TVec;
var
  Z: Single;
  T, Best: Single;
  I: Integer;
  Q: TVec;
  E: TE;
begin
  Result := P;
  Best := -1.4012984643248170709e-45;
  E := nil;
  for I := 0 to F34.dep_0079AF6C - 1 do
    if F34.dep_0079AF38(I).F1C = Key then
    begin
      E := F34.dep_0079AF38(I);
      Z := E.dep_00791F04(0);
      T := E.dep_00791F28;
      Q := dep_0050E688(dep_004A2338(E.FE8, dep_004A368C(F10, -T)), P, dep_004A368C(F10, -1.0));
      if dep_004A3910(P, Q) > Best then
      begin
        Best := dep_004A3910(P, Q);
        Result := Q;
      end;
    end;
  if E <> nil then
    Result := dep_004A2338(Result, dep_004A368C(F10, -F4));
  F20 := dep_004A3910(Result, P);
end;
end.
