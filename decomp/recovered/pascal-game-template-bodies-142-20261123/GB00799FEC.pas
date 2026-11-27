unit GB00799FEC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TF4 = class(TObject)
  Pad0: array[0..$AC-5] of Byte; FAC: Integer;
end;
TXa = class(TObject)
  F4: TF4; Pad0: array[0..7] of Byte; F10: Single; Pad1: array[0..3] of Byte; F18: Single;
end;
TS2 = class(TObject)
  Pad0: array[0..$164-5] of Byte; F164: TXa;
end;
TS1 = class(TObject)
  Pad0: array[0..$CC-5] of Byte; FCC: TS2;
end;
TIt = class(TObject)
  Pad0: array[0..$E8-5] of Byte; FE8: TVec3; FF4: Single; Pad1: array[0..$1A0-$F8-1] of Byte; F1A0: Boolean;
  function dep_007B1D58(I: Integer): TS1;
  function dep_007B1F4C: Integer;
end;
TL = class(TObject)
  F4: Integer; F8: Boolean;
  function dep_0079AF38(I: Integer): TIt;
  function dep_0079AF74(I: Integer): Integer;
  function dep_0079AF6C: Integer;
end;
TX = class(TObject)
  function dep_0074B088(A, B: Integer): TXa;
  function dep_0074B764: TVec3;
  procedure Outer(A, B: Integer);
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_005105F0(const V: TVec3): Single;
implementation
function TIt.dep_007B1D58(I: Integer): TS1; begin Result := nil; end;
function TIt.dep_007B1F4C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TIt; begin Result := nil; end;
function TL.dep_0079AF74(I: Integer): Integer; begin Result := 0; end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TX.dep_0074B088(A, B: Integer): TXa; begin Result := nil; end;
function TX.dep_0074B764: TVec3; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_005105F0(const V: TVec3): Single; begin Result := 0; end;
procedure TX.Outer(A, B: Integer);
var L10: TL; L14, L18: Integer; L1C, L20, L24, L28: Single;
  function sub_00799FEC(Flag: Boolean): Integer;
  var I: Integer;
  begin
    if dep_0074B088(A, B) = nil then begin Result := -1; Exit; end;
    if Flag and (dep_0074B088(A, B).F4 <> nil) then
      if L10.dep_0079AF74(dep_0074B088(A, B).F4.FAC) = -1 then begin Result := -1; Exit; end;
    L10.dep_0079AF38(L14).dep_007B1D58(L18).FCC.F164 := dep_0074B088(A, B);
    if dep_0074B088(A, B).F10 < L1C then L1C := dep_0074B088(A, B).F10;
    if dep_0074B088(A, B).F10 > L20 then L20 := dep_0074B088(A, B).F10;
    if dep_0074B088(A, B).F18 < L24 then L24 := dep_0074B088(A, B).F18;
    if dep_0074B088(A, B).F18 > L28 then L28 := dep_0074B088(A, B).F18;
    Inc(L18);
    if L10.dep_0079AF38(L14).dep_007B1F4C <= L18 then begin
      L10.dep_0079AF38(L14).FE8 := dep_004A2144((L20 + L1C) / 2, 0, (L28 + L24) / 2);
      L1C := 3.4E38; L24 := 3.4E38; L20 := -3.4E38; L28 := -3.4E38;
      Inc(L14);
      L18 := 0;
      if L10.dep_0079AF6C <= L14 then begin
        for I := 0 to L10.dep_0079AF6C - 1 do begin
          L10.dep_0079AF38(I).F1A0 := True;
          L10.dep_0079AF38(I).FF4 := dep_005105F0(dep_0074B764) - 180;
        end;
        L10.F8 := True;
        Result := 1;
        Exit;
      end;
    end;
    Result := 0;
  end;
begin
  L10 := nil; L14 := 0; L18 := 0; L1C := 0; L20 := 0; L24 := 0; L28 := 0;
  sub_00799FEC(True);
end;
end.
