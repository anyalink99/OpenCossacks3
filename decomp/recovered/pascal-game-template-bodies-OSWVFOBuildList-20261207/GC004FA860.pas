unit GC004FA860;
{ OSWVFOBuildList revision companion: round 146's companion unit of TMeshObject.BuildList (game-template-bodies-146,
  GC004FA860) with the OpenGL import thunks that round 146 declared in its body unit: the extension flag and the two
  extension entry points are variables of another unit (read through imported-data cells, round 30), the five
  stdcall routines are the native import thunks 0x4AFC6C (glBegin), 0x4AFCD4 (glEnd), 0x4AFD94 (glNormal3fv),
  0x4AFCA4 (glColor4fv) and 0x4AFE9C (glVertex3fv) of the OpenGL unit (dep_<VA> boundaries; GL names from the GLScene
  text the body follows, not reaching the image). }
interface
var dep_00901B35: Boolean;
var dep_009021C4: procedure(Target: Cardinal; V: Pointer); stdcall;
var dep_00902E0C: procedure(V: Pointer); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFD94(V: Pointer); stdcall;
procedure dep_004AFCA4(V: Pointer); stdcall;
procedure dep_004AFE9C(V: Pointer); stdcall;
implementation
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD94(V: Pointer); stdcall; begin end;
procedure dep_004AFCA4(V: Pointer); stdcall; begin end;
procedure dep_004AFE9C(V: Pointer); stdcall; begin end;
end.
