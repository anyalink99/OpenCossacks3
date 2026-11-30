unit GB0088F7BC_P14L;
{ _Unit104.TOSWStateCache.ResetGLMaterialColors (GLScene TGLStateCache shape): sends the default
  material colours to OpenGL, sets the current colour to white and resets the cached front/back
  material colours and shininess. The three colour constants are typed constants of this unit
  (addressed directly); the white colour is imported from another unit through its data cell. }
interface
uses GC008F590C_P14;
type
  TOSWStateCache = class(TObject)
  private
    { [0] front, [1] back; colour index 0 emission, 1 ambient, 2 diffuse, 3 specular }
    FFrontBackColors: array[0..1, 0..3] of TVector;
    FFrontBackShininess: array[0..1] of Integer;
  public
    procedure ResetGLMaterialColors;
  end;
procedure dep_004AFD64(face, pname: Cardinal; params: Pointer); stdcall;  { opengl32.glMaterialfv }
procedure dep_004AFD6C(face, pname: Cardinal; param: Integer); stdcall;   { opengl32.glMateriali }
procedure dep_004AFCA4(v: Pointer); stdcall;                             { opengl32.glColor4fv }
procedure dep_004A229C(var v: TVector; const src: TVector);              { SetVector }
implementation
const
  GL_FRONT_AND_BACK = $0408;
  GL_AMBIENT = $1200;
  GL_DIFFUSE = $1201;
  GL_SPECULAR = $1202;
  GL_EMISSION = $1600;
  GL_SHININESS = $1601;
procedure dep_004AFD64(face, pname: Cardinal; params: Pointer); stdcall; begin end;
procedure dep_004AFD6C(face, pname: Cardinal; param: Integer); stdcall; begin end;
procedure dep_004AFCA4(v: Pointer); stdcall; begin end;
procedure dep_004A229C(var v: TVector; const src: TVector); begin end;
procedure TOSWStateCache.ResetGLMaterialColors;
const
  clrBlack: TVector = (0, 0, 0, 1);
  clrGray20: TVector = (0.2, 0.2, 0.2, 1);
  clrGray80: TVector = (0.8, 0.8, 0.8, 1);
begin
  dep_004AFD64(GL_FRONT_AND_BACK, GL_AMBIENT, @clrGray20);
  dep_004AFD64(GL_FRONT_AND_BACK, GL_DIFFUSE, @clrGray80);
  dep_004AFD64(GL_FRONT_AND_BACK, GL_SPECULAR, @clrBlack);
  dep_004AFD64(GL_FRONT_AND_BACK, GL_EMISSION, @clrBlack);
  dep_004AFD6C(GL_FRONT_AND_BACK, GL_SHININESS, 0);
  dep_004AFCA4(@dep_008F590C);
  dep_004A229C(FFrontBackColors[0][0], clrBlack);
  dep_004A229C(FFrontBackColors[1][0], clrBlack);
  dep_004A229C(FFrontBackColors[0][1], clrGray20);
  dep_004A229C(FFrontBackColors[1][1], clrGray20);
  dep_004A229C(FFrontBackColors[0][2], clrGray80);
  dep_004A229C(FFrontBackColors[1][2], clrGray80);
  dep_004A229C(FFrontBackColors[0][3], clrBlack);
  dep_004A229C(FFrontBackColors[1][3], clrBlack);
  FFrontBackShininess[0] := 0;
  FFrontBackShininess[1] := 0;
end;
end.
