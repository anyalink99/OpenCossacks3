unit GB004F44D8;
interface
type
TVec = record X, Y, Z: Single; end;
TB3 = array[0..2] of Byte;
POctreeNode = ^TOctreeNode;
TOctreeNode = record
  A, B: TVec;
  Arr: array of Integer;
  Kids: array[0..7] of POctreeNode;
end;
TX = class(TObject)
  Pad0: array[4..$1F] of Byte;
  F20: Integer;
  F24: Integer;
  procedure dep_004F437C(const C; N: Integer; P: POctreeNode; var R: TVec);
  procedure sub_004F44D8(P: POctreeNode; Depth: Integer);
end;
implementation
const
  dep_008F5BE4: array[0..7] of TB3 = ((1,2,2),(2,2,2),(1,2,1),(2,2,1),(1,1,2),(2,1,2),(1,1,1),(2,1,1));
  dep_008F5BFC: array[0..7] of TB3 = ((0,1,1),(1,1,1),(0,1,0),(1,1,0),(0,0,1),(1,0,1),(0,0,0),(1,0,0));
procedure TX.dep_004F437C(const C; N: Integer; P: POctreeNode; var R: TVec); begin end;
procedure TX.sub_004F44D8(P: POctreeNode; Depth: Integer);
var I, J, K: Integer; N: POctreeNode; Kids: array[0..7] of POctreeNode; V: TVec;
begin
  while False and (@I = nil) do ;
  if F20 > Depth then begin
    for I := 0 to 7 do begin
      Inc(F24);
      New(N);
      Kids[I] := N;
      dep_004F437C(dep_008F5BFC[I], 2, P, V);
      N^.A := V;
      dep_004F437C(dep_008F5BE4[I], 2, P, V);
      N^.B := V;
      N^.Arr := nil;
      for J := 0 to 7 do N^.Kids[J] := nil;
      P^.Kids[I] := N;
    end;
    for K := 0 to 7 do sub_004F44D8(Kids[K], Depth + 1);
  end;
end;
end.
