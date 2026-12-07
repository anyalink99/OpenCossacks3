unit GC00877F38;
{ OSWObjectsLines revision companion: the routines of other units that round 236 declared in its body unit
  (game-template-bodies-236, GB00877F38_P11) as dep_<VA> boundaries: the OpenGL/GLU import thunks 0x4AFB8C glEnable,
  0x4AFC6C glBegin, 0x4AFCA4 glColor4fv, 0x4AFCD4 glEnd, 0x4AFCE4 glEvalCoord1f, 0x4AFD5C glMap1f, 0x4AFE94 glVertex3f,
  0x4AFF0C gluNewNurbsRenderer, 0x4AFF14 gluDeleteNurbsRenderer, 0x4AFF1C gluBeginCurve, 0x4AFF24 gluEndCurve,
  0x4AFF2C gluNurbsCurve, 0x4AFF34 gluNurbsProperty (stdcall), and the vector routines 0x4A2DF4 VectorLerp and
  0x4A229C SetVector (GLScene names from the text the body follows; none reaches the image). TTexPoint is GLScene
  VectorGeometry's texture point (two Singles), the type of TOSWPlane's mesh texture coordinates (OSWObjects); the
  fork's unit of these declarations is outside this description. }
interface
uses OSWVectorTypes;
type
  PGLUNurbs = Pointer;
  TTexPoint = packed record
    S, T: Single;
  end;
procedure dep_004AFB8C(cap: Cardinal); stdcall;
procedure dep_004AFC6C(mode: Cardinal); stdcall;
procedure dep_004AFCA4(v: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFCE4(u: Single); stdcall;
procedure dep_004AFD5C(target: Cardinal; u1, u2: Single; stride, order: Integer; points: Pointer); stdcall;
procedure dep_004AFE94(x, y, z: Single); stdcall;
function dep_004AFF0C: PGLUNurbs; stdcall;
procedure dep_004AFF14(nobj: PGLUNurbs); stdcall;
procedure dep_004AFF1C(nobj: PGLUNurbs); stdcall;
procedure dep_004AFF24(nobj: PGLUNurbs); stdcall;
procedure dep_004AFF2C(nobj: PGLUNurbs; nknots: Integer; knot: PSingle; stride: Integer;
  ctlarray: Pointer; order: Integer; atype: Cardinal); stdcall;
procedure dep_004AFF34(nobj: PGLUNurbs; aproperty: Cardinal; value: Single); stdcall;
procedure dep_004A2DF4(const V1, V2: TVector; t: Single; var vr: TVector);
procedure dep_004A229C(var V: TVector; const Src: TVector);
implementation
procedure dep_004AFB8C(cap: Cardinal); begin end;
procedure dep_004AFC6C(mode: Cardinal); begin end;
procedure dep_004AFCA4(v: Pointer); begin end;
procedure dep_004AFCD4; begin end;
procedure dep_004AFCE4(u: Single); begin end;
procedure dep_004AFD5C(target: Cardinal; u1, u2: Single; stride, order: Integer; points: Pointer); begin end;
procedure dep_004AFE94(x, y, z: Single); begin end;
function dep_004AFF0C: PGLUNurbs; begin Result := nil; end;
procedure dep_004AFF14(nobj: PGLUNurbs); begin end;
procedure dep_004AFF1C(nobj: PGLUNurbs); begin end;
procedure dep_004AFF24(nobj: PGLUNurbs); begin end;
procedure dep_004AFF2C(nobj: PGLUNurbs; nknots: Integer; knot: PSingle; stride: Integer;
  ctlarray: Pointer; order: Integer; atype: Cardinal); begin end;
procedure dep_004AFF34(nobj: PGLUNurbs; aproperty: Cardinal; value: Single); begin end;
procedure dep_004A2DF4(const V1, V2: TVector; t: Single; var vr: TVector); begin end;
procedure dep_004A229C(var V: TVector; const Src: TVector); begin end;
end.
