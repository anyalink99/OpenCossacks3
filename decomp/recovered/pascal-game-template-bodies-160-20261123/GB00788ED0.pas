unit GB00788ED0;
{$G+}
interface
uses GC00788ED0;
type
TTex = class(TObject)
  procedure v00; virtual; abstract;
  procedure v04; virtual; abstract;
  procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract;
  function v14: Integer; virtual; abstract;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
end;
TA0 = class(TObject)
  function dep_004EF158: TObject;
end;
TD4 = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TA0;
end;
TR = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(A, B, C, D, E, F: Integer);
end;
TX = class(TObject)
  Pad: array[0..$D4-5] of Byte;
  FD4: TD4;
  Pad2: array[0..$100-$D8-1] of Byte;
  F100: TR;
  procedure sub_00788ED0(A: TObject; B: Cardinal);
end;
implementation
function TTex.dep_004ED28C: Integer; begin Result := 0; end;
function TTex.dep_004ED284: Boolean; begin Result := False; end;
function TA0.dep_004EF158: TObject; begin Result := nil; end;
procedure TR.dep_004C0710; begin end;
procedure TR.dep_004C18C0(A, B, C, D, E, F: Integer); begin end;
procedure dep_004AFC34(target: Cardinal; level, internalformat, width, height, border: Integer; format, atype: Cardinal; pixels: Pointer); stdcall; begin end;
procedure TX.sub_00788ED0(A: TObject; B: Cardinal);
var
  R: TR;
  Fmt: Integer;
  T2: TTex;
begin
  if A = FD4.FA0.dep_004EF158 then begin
    A := A;
    
    R := F100;
    R := R;
    with TTex(A) do begin
    Fmt := dep_004ED28C;
    dep_004AFC34(B, 0, Fmt, $200, $200, 0, $1907, $1401, nil);
    T2 := TTex(A);
    if dep_00901B8D then begin
      if dep_004ED284 then dep_00902C00(B);
      R.dep_004C0710;
      R.dep_004C18C0(B, v14, $200, $200, R.F10, 0);
    end;
    end;
  end;
end;
end.
