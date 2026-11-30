//sym DodecahedronBuildList
unit GB00875304_P13L;
{ OSWObjects (a port of GLScene's GLObjects): DodecahedronBuildList, drawing the
  12 pentagonal faces of the dodecahedron as triangle fans split into triangles. }
interface
uses SysUtils;
type
  TAffineVector = array[0..2] of Single;
procedure dep_004A5654(const P1, P2, P3: TAffineVector; var VR: TAffineVector);   { CalcPlaneNormal }
procedure dep_004AFD94(V: Pointer); stdcall;     { glNormal3fv }
procedure dep_004AFC6C(Mode: Cardinal); stdcall; { glBegin }
procedure dep_004AFE9C(V: Pointer); stdcall;     { glVertex3fv }
procedure dep_004AFCD4; stdcall;                 { glEnd }
procedure DodecahedronBuildList;
implementation
const
  GL_TRIANGLES = $0004;
procedure dep_004A5654(const P1, P2, P3: TAffineVector; var VR: TAffineVector); begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFC6C(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure DodecahedronBuildList;
const
  Vertices: packed array[0..19] of TAffineVector =
    ((-0.4854101836681366, 0.0, 0.18541020154953003),
     (-0.4854101836681366, 0.0, -0.18541020154953003),
     (0.4854101836681366, 0.0, -0.18541020154953003),
     (0.4854101836681366, 0.0, 0.18541020154953003),
     (0.18541020154953003, -0.4854101836681366, 0.0),
     (-0.18541020154953003, -0.4854101836681366, 0.0),
     (-0.18541020154953003, 0.4854101836681366, 0.0),
     (0.18541020154953003, 0.4854101836681366, 0.0),
     (0.0, 0.18541020154953003, -0.4854101836681366),
     (0.0, -0.18541020154953003, -0.4854101836681366),
     (0.0, -0.18541020154953003, 0.4854101836681366),
     (0.0, 0.18541020154953003, 0.4854101836681366),
     (-0.30000001192092896, -0.30000001192092896, 0.30000001192092896),
     (-0.30000001192092896, -0.30000001192092896, -0.30000001192092896),
     (0.30000001192092896, -0.30000001192092896, -0.30000001192092896),
     (0.30000001192092896, -0.30000001192092896, 0.30000001192092896),
     (-0.30000001192092896, 0.30000001192092896, 0.30000001192092896),
     (-0.30000001192092896, 0.30000001192092896, -0.30000001192092896),
     (0.30000001192092896, 0.30000001192092896, -0.30000001192092896),
     (0.30000001192092896, 0.30000001192092896, 0.30000001192092896));
  Polygons: packed array[0..11] of packed array[0..4] of Byte =
    ((0, 12, 10, 11, 16),
     (1, 17, 8, 9, 13),
     (2, 14, 9, 8, 18),
     (3, 19, 11, 10, 15),
     (4, 14, 2, 3, 15),
     (5, 12, 0, 1, 13),
     (6, 17, 1, 0, 16),
     (7, 19, 3, 2, 18),
     (8, 17, 6, 7, 18),
     (9, 14, 4, 5, 13),
     (10, 12, 5, 4, 15),
     (11, 19, 7, 6, 16));
var
  I, J: Integer;
  N: TAffineVector;
  FaceIndices: PByteArray;
begin
  for I := 0 to 11 do
  begin
    FaceIndices := @Polygons[I];
    dep_004A5654(Vertices[FaceIndices^[0]], Vertices[FaceIndices^[1]],
      Vertices[FaceIndices^[2]], N);
    dep_004AFD94(@N);
    dep_004AFC6C(GL_TRIANGLES);
    for J := 1 to 3 do
    begin
      dep_004AFE9C(@Vertices[FaceIndices^[0]]);
      dep_004AFE9C(@Vertices[FaceIndices^[J]]);
      dep_004AFE9C(@Vertices[FaceIndices^[J + 1]]);
    end;
    dep_004AFCD4;
  end;
end;
end.
