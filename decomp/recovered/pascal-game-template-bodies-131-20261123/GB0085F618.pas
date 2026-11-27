unit GB0085F618;
interface
type
T2 = record X, Y: Single; end;
TVec = record X, Y, Z: Single; end;
TItem = record Tag: Integer; V: TVec; end;
PItem = ^TItem;
TA2 = array[0..1000] of T2;
PA2 = ^TA2;
TPathList = class(TObject)
  function dep_007D1E20: Integer;
  function dep_007D5A2C(I: Integer): PItem;
  procedure dep_007D5A40(const V: TVec);
  procedure dep_007D5A8C(I: Integer);
end;
T10 = class(TObject)
  Pad0: array[4..$CB] of Byte;
  FCC: TPathList;
end;
TF8 = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: T10;
  function dep_0084BC8C(const A, B: TVec; var Q: TVec): Boolean;
end;
TConv = class(TObject)
  procedure dep_007D9440(const P: T2; var R: TVec);
end;
TX = class(TObject)
  F4: TConv;
  F8: TF8;
  FC: Integer;
  F10: T2;
  F18: T2;
  F20: PA2;
  procedure sub_0085F618;
end;
implementation
function TPathList.dep_007D1E20: Integer; begin Result := 0; end;
function TPathList.dep_007D5A2C(I: Integer): PItem; begin Result := nil; end;
procedure TPathList.dep_007D5A40(const V: TVec); begin end;
procedure TPathList.dep_007D5A8C(I: Integer); begin end;
function TF8.dep_0084BC8C(const A, B: TVec; var Q: TVec): Boolean; begin Result := False; end;
procedure TConv.dep_007D9440(const P: T2; var R: TVec); begin end;
procedure TX.sub_0085F618;
var Cur, Prev: Boolean; Q, P: TVec; B: TPathList; I, K: Integer;
  function dep_0085F558(A, C: Integer): Boolean;
  begin
    Result := FC > A + C;
  end;
begin
  B := F8.F10.FCC;
  F4.dep_007D9440(F10, P);
  B.dep_007D5A40(P);
  if FC > 2 then begin
    Prev := dep_0085F558(0, 1);
    for I := 2 to FC - 1 do begin
      Cur := dep_0085F558(I - 1, I);
      if Cur <> Prev then begin
        F4.dep_007D9440(F20^[I - 1], P);
        B.dep_007D5A40(P);
        Prev := Cur;
      end;
    end;
  end;
  F4.dep_007D9440(F18, P);
  B.dep_007D5A40(P);
  I := 0;
  while I < B.dep_007D1E20 - 1 do begin
    K := I + 2;
    while K < B.dep_007D1E20 do begin
      if F8.dep_0084BC8C(B.dep_007D5A2C(I)^.V, B.dep_007D5A2C(K)^.V, Q) then Break;
      B.dep_007D5A8C(K - 1);
    end;
    Inc(I);
  end;
end;
end.
