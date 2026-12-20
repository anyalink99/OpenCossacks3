unit OSWMeshUtils;
{$I oc3.inc}

{ Mesh helpers of the native unit OSWMeshUtils (code 0x4F4FB8..0x4F5130): triangle strip to triangle list.
  Ported from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses OSWVectorLists;

{ 0x4F4FB8: strip vertices -> list of triangles (odd triangles reversed) }
procedure Sub_004F4FB8(Strip, List: TAffineVectorList);
{ 0x4F5024: indexed strip (Indices into Vertices) -> list of triangles }
procedure Sub_004F5024(Vertices: TAffineVectorList; Indices: TIntegerList; List: TAffineVectorList);
procedure ConvertStripToList(Strip, List: TAffineVectorList); overload; inline;
procedure ConvertStripToList(Vertices: TAffineVectorList; Indices: TIntegerList; List: TAffineVectorList); overload; inline;

implementation

uses OSWGeometry;

procedure Sub_004F4FB8(Strip, List: TAffineVectorList);
var
  I: Integer;
  P: PAffineVectorArray;
begin
  List.Sub_004A9670(List.Count + 3 * (Strip.Count - 2));
  P := Strip.List;
  for I := 0 to Strip.Count - 3 do
    if (I and 1) = 0 then
      List.Sub_004A9C50(P^[I], P^[I + 1], P^[I + 2])
    else
      List.Sub_004A9C50(P^[I + 2], P^[I + 1], P^[I]);
end;

procedure Sub_004F5024(Vertices: TAffineVectorList; Indices: TIntegerList; List: TAffineVectorList);
var
  I: Integer;
  P: PAffineVectorArray;
begin
  List.Sub_004A9670(List.Count + 3 * (Indices.Count - 2));
  P := Vertices.List;
  for I := 0 to Indices.Count - 3 do
    if (I and 1) = 0 then
      List.Sub_004A9C50(P^[Indices.Sub_004AA618(I)], P^[Indices.Sub_004AA618(I + 1)],
        P^[Indices.Sub_004AA618(I + 2)])
    else
      List.Sub_004A9C50(P^[Indices.Sub_004AA618(I + 2)], P^[Indices.Sub_004AA618(I + 1)],
        P^[Indices.Sub_004AA618(I)]);
end;

procedure ConvertStripToList(Strip, List: TAffineVectorList);
begin
  Sub_004F4FB8(Strip, List);
end;

procedure ConvertStripToList(Vertices: TAffineVectorList; Indices: TIntegerList; List: TAffineVectorList);
begin
  Sub_004F5024(Vertices, Indices, List);
end;

end.
