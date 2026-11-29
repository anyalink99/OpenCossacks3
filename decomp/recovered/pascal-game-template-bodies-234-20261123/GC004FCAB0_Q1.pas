unit GC004FCAB0_Q1;
interface
type
  TGLProcI = procedure(Cap: Cardinal); stdcall;
  TGLProcII = procedure(First, Count: Integer); stdcall;
  TGLProc = procedure; stdcall;
  TGLProcP = procedure(V: Pointer); stdcall;
  TGLProcIP = procedure(Target: Cardinal; V: Pointer); stdcall;
  TGLPointerProc = procedure(Size, Typ, Stride: Integer; P: Pointer); stdcall;
var
  dep_00901B84: Boolean;
  dep_00902174: TGLProcI;
  dep_009021C4: TGLProcIP;
  dep_009029A0: TGLProcII;
  dep_009029A4: TGLProc;
  dep_00902E0C: TGLProcP;
  dep_00902E30: TGLPointerProc;
  dep_00902E34: TGLProcI;
  dep_00902E38: TGLProcI;
implementation
end.
