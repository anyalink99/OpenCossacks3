"""Generate port/game/OSWOpenGL.pas: the game's OpenGL header unit (native _Unit97, 0x004AFB14..0x004BDD10).

Sources: the recovered loader (decomp/recovered/pascal-opengl: slot names, ReadExtensions,
ReadImplementationProperties, ReadWGLExtensions, ReadWGLImplementationProperties, GL info), the
OSWOpenGL bundle (exact bodies of the small routines) and, for declarations that are correct on win64
(pointer-sized integers, handles), FPC's own packages/opengl gl.pp, glext.pp and glu.pp.

    python tools/port/gen_oswopengl.py
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FPCGL = ROOT / '.local/fpc64/fpc/3.2.2/source/packages/opengl/src'
REC = ROOT / 'decomp/recovered/pascal-opengl'
OUT = ROOT / 'port/game/OSWOpenGL.pas'

SECTION = re.compile(r'^(?:\s*(type|const|var|resourcestring)\s*$|(implementation|procedure|function)\b)', re.I)
FUNC = re.compile(r'(\w+)\s*:\s*(procedure|function)\s*(\((?:[^()]|\([^)]*\))*\))?\s*(:\s*[\w.]+)?\s*;\s*extdecl\s*;',
                  re.I | re.S)


def strip_comments(s):
    s = re.sub(r'\{[^$][^}]*\}', '', s)
    s = re.sub(r'\(\*.*?\*\)', '', s, flags=re.S)
    s = re.sub(r'//[^\n]*', '', s)
    return s


# Routines exported by the Windows glu32.dll (GLU 1.2); other glu.pp routines are declared as variables.
GLU32_EXPORTS = set('''gluBeginCurve gluBeginPolygon gluBeginSurface gluBeginTrim gluBuild1DMipmaps gluBuild2DMipmaps gluCylinder gluDeleteNurbsRenderer gluDeleteQuadric gluDeleteTess gluDisk gluEndCurve gluEndPolygon gluEndSurface gluEndTrim gluErrorString gluErrorUnicodeStringEXT gluGetNurbsProperty gluGetString gluGetTessProperty gluLoadSamplingMatrices gluLookAt gluNewNurbsRenderer gluNewQuadric gluNewTess gluNextContour gluNurbsCallback gluNurbsCurve gluNurbsProperty gluNurbsSurface gluOrtho2D gluPartialDisk gluPerspective gluPickMatrix gluProject gluPwlCurve gluQuadricCallback gluQuadricDrawStyle gluQuadricNormals gluQuadricOrientation gluQuadricTexture gluScaleImage gluSphere gluTessBeginContour gluTessBeginPolygon gluTessCallback gluTessEndContour gluTessEndPolygon gluTessNormal gluTessProperty gluTessVertex gluUnProject'''.split())
DEFINES = {'WINDOWS', 'MSWINDOWS', 'WIN64', 'CPU64', 'CPUX86_64', 'FPC'}


def preprocess(s):
    """Evaluate {$ifdef}/{$ifndef}/{$else}/{$endif} for x86_64-win64; drop other directives."""
    out, stack = [], []
    for line in s.splitlines():
        m = re.match(r'^\s*\{\$(ifdef|ifndef|else|endif|if|elseif|ifend)\b\s*([^}]*)\}', line, re.I)
        if m:
            d, arg = m.group(1).lower(), m.group(2).strip().split()
            sym = arg[0].upper() if arg else ''
            parent = all(stack)
            if d == 'ifdef':
                stack.append(sym in DEFINES)
            elif d == 'ifndef':
                stack.append(sym not in DEFINES)
            elif d == 'if':
                stack.append(False)
            elif d in ('else', 'elseif') and stack:
                stack[-1] = not stack[-1]
            elif d in ('endif', 'ifend') and stack:
                stack.pop()
            continue
        if all(stack):
            out.append(re.sub(r'\{\$[^}]*\}', '', line))
    return '\n'.join(out)


def interface_of(path):
    s = preprocess(path.read_text(encoding='latin-1'))
    i = re.search(r'^\s*interface\b', s, re.M | re.I).end()
    j = re.search(r'^\s*implementation\b', s, re.M | re.I).start()
    return strip_comments(s[i:j])


def sections(text, kind):
    """Yield the bodies of all sections of one kind (type/const/var)."""
    out, cur = [], None
    for line in text.splitlines():
        m = SECTION.match(line)
        if m:
            cur = m.group(1).lower() if m.group(1) else None
            continue
        if cur == kind:
            out.append(line)
    return '\n'.join(out)


def consts(text):
    res = {}
    for m in re.finditer(r'^\s*(\w+)\s*=\s*([^;]+);', sections(text, 'const'), re.M):
        res.setdefault(m.group(1), m.group(2).strip())
    return res


def funcs(text):
    res = {}
    for m in FUNC.finditer(sections(text, 'var')):
        name, kind, params, ret = m.group(1), m.group(2).lower(), m.group(3) or '', m.group(4) or ''
        params = ' '.join(params.split())
        params = re.sub(r'([(;]\s*)const\s+', r'\1', params)  # by-value pointers, as the game's own header
        res.setdefault(name, (kind, params, ret.replace(' ', '')))
    return res


def main():
    gl, glext, glu = (interface_of(FPCGL / n) for n in ('gl.pp', 'glext.pp', 'glu.pp'))
    core = funcs(gl)
    ext = funcs(glext)
    glu_f = funcs(glu)
    # glu.pp declares its routines as variables too; it also has types/consts.
    allconst = {}
    for t in (gl, glext, glu):
        for k, v in consts(t).items():
            allconst.setdefault(k, v)
    # recovered slots / flags
    rec = (REC / 'C3GLProcedures.pas').read_text(encoding='latin-1')
    rec_int = rec[:rec.index('\nimplementation')]
    rec_impl = rec[rec.index('\nimplementation') + len('\nimplementation'):]
    slots, flags, typed = [], [], {}
    for m in re.finditer(r'^\s*(\w+)\s*:\s*(.+?);\s*$', sections(rec_int, 'var'), re.M):
        n, t = m.group(1), m.group(2)
        if t == 'Boolean':
            flags.append(n)
        elif t == 'TGLRawProc':
            slots.append(n)
        elif t.lower().startswith(('procedure', 'function')):
            slots.append(n)
            typed[n] = t
    flagset = {f.lower() for f in flags}
    # bundle bodies for exact small routines
    bundle = json.loads((ROOT / '.local/port/bundles/OSWOpenGL.json').read_text(encoding='utf-8'))
    body = {f['va']: f.get('body') or '' for f in bundle['functions']}

    L = []
    w = L.append
    w('unit OSWOpenGL;')
    w('{$I oc3.inc}')
    w('')
    w('{ The game\'s OpenGL header unit (native unnamed unit _Unit97, 0x004AFB14..0x004BDD10): GL 1.1/GLU static')
    w('  imports, the extension entry points and implementation flags filled by ReadExtensions and')
    w('  ReadImplementationProperties, and the loader helpers. Generated by tools/port/gen_oswopengl.py from the')
    w('  recovered loader (decomp/recovered/pascal-opengl), the OSWOpenGL bundle and FPC\'s gl/glext/glu')
    w('  declarations (win64-correct pointer-sized parameters). Do not edit by hand. }')
    w('')
    w('interface')
    w('')
    w('uses Windows, SysUtils;')
    w('')
    w('const')
    w("  opengl32 = 'OpenGL32.dll';")
    w("  glu32 = 'GLU32.dll';")
    w('')
    w('type')
    w('  GLenum = Cardinal;      PGLenum = ^GLenum;')
    w('  GLboolean = ByteBool;   PGLboolean = ^GLboolean;')
    w('  GLbitfield = Cardinal;  PGLbitfield = ^GLbitfield;')
    w('  GLbyte = ShortInt;      PGLbyte = ^GLbyte;')
    w('  GLshort = SmallInt;     PGLshort = ^GLshort;')
    w('  GLint = Integer;        PGLint = ^GLint;')
    w('  GLsizei = Integer;      PGLsizei = ^GLsizei;')
    w('  GLubyte = Byte;         PGLubyte = ^GLubyte;')
    w('  GLushort = Word;        PGLushort = ^GLushort;')
    w('  GLuint = Cardinal;      PGLuint = ^GLuint;')
    w('  GLfloat = Single;       PGLfloat = ^GLfloat;')
    w('  GLclampf = Single;      PGLclampf = ^GLclampf;')
    w('  GLdouble = Double;      PGLdouble = ^GLdouble;')
    w('  GLclampd = Double;      PGLclampd = ^GLclampd;')
    w('  PGLvoid = Pointer;      PPGLvoid = ^PGLvoid;')
    w('  GLvoid = Pointer;       PGLPointer = ^Pointer;')
    w('  TGLenum = GLenum; TGLboolean = GLboolean; TGLbitfield = GLbitfield; TGLbyte = GLbyte;')
    w('  TGLshort = GLshort; TGLint = GLint; TGLsizei = GLsizei; TGLubyte = GLubyte; TGLushort = GLushort;')
    w('  TGLuint = GLuint; TGLfloat = GLfloat; TGLclampf = GLclampf; TGLdouble = GLdouble; TGLclampd = GLclampd;')
    w('  PGLPCharArray = ^PAnsiChar;')
    known = {x.lower() for x in re.findall(r'\b(\w+)\s*=', '\n'.join(L))}
    # FPC glext/glu types (handles, intptr, sync, callbacks), minus the ones above
    for src in (glext, glu):
        tsec = sections(src, 'type')
        stmts, cur, depth = [], '', 0
        for ch in tsec:
            cur += ch
            if ch == '(':
                depth += 1
            elif ch == ')':
                depth -= 1
            elif ch == ';' and depth == 0:
                stmts.append(cur)
                cur = ''
        merged = []
        for st in stmts:
            st = ' '.join(st.split())
            if st in ('extdecl;', 'stdcall;', 'cdecl;') and merged:
                merged[-1] = merged[-1][:-1] + '; stdcall;'
                continue
            merged.append(st)
        for st in merged:
            for part in [st]:
                m = re.match(r'^(\w+)\s*=\s*(.+);$', part.strip())
                if not m:
                    continue
                n, v = m.group(1), m.group(2)
                if n.lower() in known:
                    continue
                known.add(n.lower())
                v = v.replace('extdecl', 'stdcall')
                w(f'  {n} = {v};')
    w('')
    w('const')
    seen_c = set()
    for n, v in allconst.items():
        if n.lower() in flagset or n.lower() in ('opengl32', 'glu32') or n.lower() in seen_c:
            continue
        seen_c.add(n.lower())
        w(f'  {n} = {v};')
    w('')
    w('{ GL 1.1 core: static imports of opengl32.dll, as the original. }')
    decl_names = set()
    slotset = {x.lower() for x in slots}
    for n, (kind, params, ret) in core.items():
        if n.lower() in slotset or not n.startswith('gl'):
            continue
        decl_names.add(n.lower())
        w(f'{kind} {n}{params}{ret}; stdcall; external opengl32;')
    w('')
    w('{ GLU: static imports of glu32.dll. }')
    glu_vars = []
    for n, (kind, params, ret) in glu_f.items():
        if n.lower() in decl_names or n.lower() in slotset:
            continue
        if n not in GLU32_EXPORTS:
            glu_vars.append(n)
            continue
        decl_names.add(n.lower())
        w(f'{kind} {n}{params}{ret}; stdcall; external glu32;')
    w('')
    w('var')
    w('  { Extension entry points: filled by ReadExtensions / ReadWGLExtensions. }')
    slot_kind = {}
    for n in slots:
        if n.lower() in decl_names:
            continue
        decl_names.add(n.lower())
        sig = ext.get(n) or core.get(n) or glu_f.get(n)
        if sig:
            kind, params, ret = sig
            w(f'  {n}: {kind}{params}{ret}; stdcall;')
            slot_kind[n] = 'proc'
        elif n in typed:
            t = typed[n].rstrip(';')
            if 'stdcall' not in t:
                t += '; stdcall'
            w(f'  {n}: {t};')
            slot_kind[n] = 'proc'
        else:
            w(f'  {n}: Pointer;')
            slot_kind[n] = 'ptr'
    for n in glu_vars:
        kind, params, ret = glu_f[n]
        decl_names.add(n.lower())
        w(f'  {n}: {kind}{params}{ret}; stdcall;  {{ not in the Windows glu32.dll }}')
    # glext entry points the recovered registry does not load stay declared (nil) for callers
    for n, (kind, params, ret) in ext.items():
        if n.lower() in decl_names:
            continue
        decl_names.add(n.lower())
        w(f'  {n}: {kind}{params}{ret}; stdcall;')
    w('')
    w('  { Implementation flags: filled by ReadImplementationProperties. }')
    for f in flags:
        w(f'  {f}: Boolean;')
    w('')
    w('  MaxAnisotropy: Single = 1;')
    w('  vIgnoreOpenGLErrors: Boolean = True;  { 0x008F4C88 }')
    w('  GLHandle: HINST;                      { 0x00902DFC }')
    w('  GLUHandle: HINST;                     { 0x00902E00 }')
    w('')
    w('type')
    w('  EOpenGLError = class(Exception);')
    w('  TGLVendor = (gvUnknown, gvATI, gvNVidia, gvIntel, gvVMware);')
    w('')
    w('var')
    w('  CachedVendor: TGLVendor = gvUnknown;')
    w('  CachedGLVersion: Integer = -1;')
    w('  CachedRendererDigits: Integer = -1;')
    w('')
    w('function GetGLVendor: TGLVendor;                                         { 0x004B004C }')
    w('function VersionCharIsDigit(C: AnsiChar): Boolean;                       { 0x004B0160 }')
    w('function GetGLVersionDigits: Integer;                                    { 0x004B016C }')
    w('function ClampInt(V, Lo, Hi: Integer): Integer;                          { 0x004B0228 }')
    w('function GetRendererDigits: Integer;                                     { 0x004B0234 }')
    w('function GLGetProcAddress(ProcName: PAnsiChar): Pointer;                 { 0x004B02FC }')
    w('procedure CheckOpenGLError;                                              { 0x004B0304 }')
    w('procedure ClearGLError;                                                  { 0x004B03B8 }')
    w('procedure ReadExtensions;                                                { 0x004B03D0 }')
    w('procedure ReadWGLExtensions;                                             { 0x004BA4A4 }')
    w('procedure TrimAndSplitVersionString(Buffer: AnsiString; var Max, Min: Integer); { 0x004BA8A0 }')
    w('function CheckVersion(ReqMajor, ReqMinor, ActualMajor, ActualMinor: Integer): Boolean; { 0x004BAA40 }')
    w('procedure ReadImplementationProperties;                                  { 0x004BAAB8 }')
    w('procedure ReadWGLImplementationProperties;                               { 0x004BD754 }')
    w('procedure CloseOpenGL;                                                   { 0x004BDB78 }')
    w('function InitOpenGL: Boolean;                                            { 0x004BDBB0 }')
    w('function InitOpenGLFromLibrary(const GLName, GLUName: AnsiString): Boolean; { 0x004BDC04 }')
    w('function IsOpenGLInitialized: Boolean;                                   { 0x004BDC7C }')
    w('function IsMesaGL: Boolean;                                              { 0x004BDC84 }')
    w('')
    w('{ Native-address aliases (callers ported from bodies that name the routines by address). }')
    aliases = [('Sub_004B004C', 'function', ': TGLVendor', '', 'GetGLVendor'),
               ('Sub_004B0160', 'function', ': Boolean', '(C: AnsiChar)', 'VersionCharIsDigit(C)'),
               ('Sub_004B016C', 'function', ': Integer', '', 'GetGLVersionDigits'),
               ('Sub_004B0234', 'function', ': Integer', '', 'GetRendererDigits'),
               ('Sub_004B02FC', 'function', ': Pointer', '(ProcName: PAnsiChar)', 'GLGetProcAddress(ProcName)'),
               ('Sub_004B0304', 'procedure', '', '', 'CheckOpenGLError'),
               ('Sub_004B03B8', 'procedure', '', '', 'ClearGLError'),
               ('Sub_004B03D0', 'procedure', '', '', 'ReadExtensions'),
               ('Sub_004BA4A4', 'procedure', '', '', 'ReadWGLExtensions'),
               ('Sub_004BAAB8', 'procedure', '', '', 'ReadImplementationProperties'),
               ('Sub_004BD754', 'procedure', '', '', 'ReadWGLImplementationProperties'),
               ('Sub_004BDB78', 'procedure', '', '', 'CloseOpenGL'),
               ('Sub_004BDBB0', 'function', ': Boolean', '', 'InitOpenGL'),
               ('Sub_004BDC7C', 'function', ': Boolean', '', 'IsOpenGLInitialized'),
               ('Sub_004BDC84', 'function', ': Boolean', '', 'IsMesaGL')]
    for n, k, r, p, _ in aliases:
        w(f'{k} {n}{p}{r}; inline;')
    w('')
    w('implementation')
    w('')
    w('uses Math;')
    w('')
    # GL info (C3GLInfo, exact)
    w('''function GetGLVendor: TGLVendor;
var
  VendorName: AnsiString;
begin
  if CachedVendor = gvUnknown then
  begin
    VendorName := LowerCase(AnsiString(PAnsiChar(glGetString(GL_VENDOR))));
    if Pos('nvidia', VendorName) > 0 then CachedVendor := gvNVidia
    else if Pos('intel', VendorName) > 0 then CachedVendor := gvIntel
    else if Pos('ati', VendorName) > 0 then CachedVendor := gvATI
    else if Pos('vmware', VendorName) > 0 then CachedVendor := gvVMware;
  end;
  Result := CachedVendor;
end;

function VersionCharIsDigit(C: AnsiChar): Boolean;
begin
  if C in ['0'..'9'] then Result := True else Result := False;
end;

function GetGLVersionDigits: Integer;
var
  Buffer, Digits: AnsiString;
  I: Integer;
begin
  if CachedGLVersion = -1 then
  begin
    Buffer := AnsiString(PAnsiChar(glGetString(GL_VERSION)));
    I := 1;
    Digits := '';
    while I <= Length(Buffer) do
    begin
      if VersionCharIsDigit(Buffer[I]) then Digits := Digits + Buffer[I];
      Inc(I);
    end;
    CachedGLVersion := StrToIntDef(string(Digits), -1);
  end;
  Result := CachedGLVersion;
end;

function ClampInt(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

function GetRendererDigits: Integer;
var
  Buffer, Digits: AnsiString;
  I: Integer;
begin
  if CachedRendererDigits = -1 then
  begin
    Buffer := AnsiString(PAnsiChar(glGetString(GL_RENDERER)));
    I := 1;
    Digits := '';
    while (I <= Length(Buffer)) and (Length(Digits) < 4) do
    begin
      if VersionCharIsDigit(Buffer[I]) then Digits := Digits + Buffer[I];
      Inc(I);
    end;
    CachedRendererDigits := StrToIntDef(string(Digits), -1);
  end;
  Result := CachedRendererDigits;
end;

function GLGetProcAddress(ProcName: PAnsiChar): Pointer;
begin
  Result := wglGetProcAddress(ProcName);
end;

procedure CheckOpenGLError;
var
  E: GLenum;
  W: Word;
begin
  E := glGetError;
  if E <> GL_NO_ERROR then
  begin
    W := 0;
    try
      while (glGetError <> GL_NO_ERROR) and (W < 6) do Inc(W);
    except
    end;
    if not vIgnoreOpenGLErrors then
      raise EOpenGLError.Create(string(AnsiString(PAnsiChar(gluErrorString(E)))));
  end;
end;

procedure ClearGLError;
var
  N: Integer;
begin
  N := 0;
  while (glGetError <> GL_NO_ERROR) and (N < 6) do Inc(N);
end;
''')
    # ReadExtensions / ReadWGLExtensions / CheckVersion / ReadImplementationProperties / ReadWGLImplementationProperties
    impl = rec_impl
    impl = impl[:impl.rindex('end.')]

    def fix_assign(m):
        n = m.group(1)
        if slot_kind.get(n) == 'proc':
            return f' @{n} := GLGetProcAddress('
        return f' {n} := GLGetProcAddress('
    impl = re.sub(r'^\s*(\w+)\s*:=\s*GLGetProcAddress\(', fix_assign, impl, flags=re.M)
    impl = impl.replace('Buffer:=glGetString($1F02);', 'Buffer:=AnsiString(PAnsiChar(glGetString($1F02)));')
    impl = impl.replace('Buffer:=glGetString($1F03);', 'Buffer:=AnsiString(PAnsiChar(glGetString($1F03)));')
    impl = impl.replace('Buffer:=gluGetString($189C0);', 'Buffer:=AnsiString(PAnsiChar(gluGetString($189C0)));')
    impl = impl.replace('Buffer:=gluGetString($189C1);', 'Buffer:=AnsiString(PAnsiChar(gluGetString($189C1)));')
    impl = impl.replace('Buffer:=wglGetExtensionsStringARB(wglGetCurrentDC)',
                        'Buffer:=AnsiString(PAnsiChar(wglGetExtensionsStringARB(wglGetCurrentDC)))')
    w(impl)
    w('''procedure TrimAndSplitVersionString(Buffer: AnsiString; var Max, Min: Integer);
var
  Separator: Integer;
begin
  try
    Separator := Pos('.', Buffer);
    if (Separator > 1) and (Separator < Length(Buffer)) and (Buffer[Separator - 1] in ['0'..'9']) and
      (Buffer[Separator + 1] in ['0'..'9']) then
    begin
      Dec(Separator);
      while (Separator > 0) and (Buffer[Separator] in ['0'..'9']) do
        Dec(Separator);
      Delete(Buffer, 1, Separator);
      Separator := Pos('.', Buffer);
      Inc(Separator);
      while (Separator <= Length(Buffer)) and (Buffer[Separator] in ['0'..'9']) do
        Inc(Separator);
      Delete(Buffer, Separator, 255);
      Separator := Pos('.', Buffer);
      Max := StrToInt(string(Copy(Buffer, 1, Separator - 1)));
      Min := StrToInt(string(Copy(Buffer, Separator + 1, 255)));
    end
    else
      Abort;
  except
    Min := 0;
    Max := 0;
  end;
end;

procedure CloseOpenGL;
begin
  if GLHandle <> 0 then
  begin
    FreeLibrary(GLHandle);
    GLHandle := 0;
  end;
  if GLUHandle <> 0 then
  begin
    FreeLibrary(GLUHandle);
    GLUHandle := 0;
  end;
end;

function InitOpenGLFromLibrary(const GLName, GLUName: AnsiString): Boolean;
begin
  Result := False;
  CloseOpenGL;
  GLHandle := LoadLibraryA(PAnsiChar(GLName));
  GLUHandle := LoadLibraryA(PAnsiChar(GLUName));
  if (GLHandle <> 0) and (GLUHandle <> 0) then
    Result := True
  else
  begin
    if GLHandle <> 0 then FreeLibrary(GLHandle);
    if GLUHandle <> 0 then FreeLibrary(GLUHandle);
  end;
end;

function InitOpenGL: Boolean;
begin
  if (GLHandle = 0) or (GLUHandle = 0) then
    Result := InitOpenGLFromLibrary('opengl32.dll', 'GLU32.dll')
  else
    Result := True;
end;

function IsOpenGLInitialized: Boolean;
begin
  Result := InitOpenGL;
end;

function IsMesaGL: Boolean;
begin
  Result := GLGetProcAddress('glResizeBuffersMESA') <> nil;
end;
''')
    for n, k, r, p, call in aliases:
        if k == 'function':
            w(f'{k} {n}{p}{r};\nbegin\n  Result := {call};\nend;\n')
        else:
            w(f'{k} {n}{p}{r};\nbegin\n  {call};\nend;\n')
    w('initialization')
    w('  { 0x004BDD10: Set8087CW($133F), every floating-point exception masked; on x86_64 also the SSE unit. }')
    w('  Set8087CW($133F);')
    w('  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision]);')
    w('finalization')
    w('  CloseOpenGL;')
    w('end.')
    OUT.write_text('\n'.join(L) + '\n', encoding='utf-8')
    print('core', len(core), 'glu', len(glu_f), 'ext typed', sum(1 for v in slot_kind.values() if v == 'proc'),
          'raw', sum(1 for v in slot_kind.values() if v == 'ptr'), 'flags', len(flags), 'consts', len(allconst))


if __name__ == '__main__':
    main()
