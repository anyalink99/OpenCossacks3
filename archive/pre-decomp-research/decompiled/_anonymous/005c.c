// =============================================================== //
// Anonymous bucket: 0x005cxxxx  (58 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_005c01fc             @ 005c01fc  body=52, c=1/2
//   FUN_005c09d8             @ 005c09d8  body=52, c=1/2
//   FUN_005c0dfc             @ 005c0dfc  body=52, c=1/2
//   FUN_005c1630             @ 005c1630  body=52, c=1/2
//   FUN_005c1bbc             @ 005c1bbc  body=52, c=1/2
//   FUN_005c255c             @ 005c255c  body=52, c=1/2
//   FUN_005c30b8             @ 005c30b8  body=52, c=1/2
//   FUN_005c4028             @ 005c4028  body=52, c=1/2
//   FUN_005c4cf0             @ 005c4cf0  body=52, c=1/2
//   FUN_005c5dcc             @ 005c5dcc  body=52, c=1/2
//   FUN_005c6a70             @ 005c6a70  body=52, c=1/2
//   FUN_005c7b28             @ 005c7b28  body=52, c=1/2
//   FUN_005c8938             @ 005c8938  body=52, c=1/2
//   FUN_005c9b5c             @ 005c9b5c  body=52, c=1/2
//   FUN_005caf24             @ 005caf24  body=52, c=1/2
//   FUN_005cc700             @ 005cc700  body=52, c=1/2
//   FUN_005cdc34             @ 005cdc34  body=52, c=1/2
//   FUN_005cf578             @ 005cf578  body=259, c=20/8
//   FUN_005cf6a4             @ 005cf6a4  body=23, c=20/0
//   FUN_005cf6bc             @ 005cf6bc  body=94, c=1/4
//   FUN_005cf728             @ 005cf728  body=9, c=1/1
//   FUN_005cf734             @ 005cf734  body=94, c=1/4
//   FUN_005cf7a0             @ 005cf7a0  body=9, c=1/1
//   FUN_005cf7ac             @ 005cf7ac  body=94, c=1/4
//   FUN_005cf818             @ 005cf818  body=9, c=1/1
//   FUN_005cf824             @ 005cf824  body=94, c=1/4
//   FUN_005cf890             @ 005cf890  body=9, c=1/1
//   FUN_005cf89c             @ 005cf89c  body=94, c=1/4
//   FUN_005cf908             @ 005cf908  body=9, c=1/1
//   FUN_005cf914             @ 005cf914  body=94, c=1/4
//   FUN_005cf980             @ 005cf980  body=9, c=1/1
//   FUN_005cf98c             @ 005cf98c  body=94, c=1/4
//   FUN_005cf9f8             @ 005cf9f8  body=9, c=1/1
//   FUN_005cfa04             @ 005cfa04  body=94, c=1/4
//   FUN_005cfa70             @ 005cfa70  body=9, c=1/1
//   FUN_005cfa7c             @ 005cfa7c  body=94, c=1/4
//   FUN_005cfae8             @ 005cfae8  body=9, c=1/1
//   FUN_005cfaf4             @ 005cfaf4  body=94, c=1/4
//   FUN_005cfb60             @ 005cfb60  body=9, c=1/1
//   FUN_005cfb6c             @ 005cfb6c  body=94, c=1/4
//   FUN_005cfbd8             @ 005cfbd8  body=9, c=1/1
//   FUN_005cfbe4             @ 005cfbe4  body=94, c=1/4
//   FUN_005cfc50             @ 005cfc50  body=9, c=1/1
//   FUN_005cfc5c             @ 005cfc5c  body=94, c=1/4
//   FUN_005cfcc8             @ 005cfcc8  body=9, c=1/1
//   FUN_005cfcd4             @ 005cfcd4  body=100, c=1/4
//   FUN_005cfd44             @ 005cfd44  body=12, c=1/1
//   FUN_005cfd50             @ 005cfd50  body=100, c=1/4
//   FUN_005cfdc0             @ 005cfdc0  body=12, c=1/1
//   FUN_005cfdcc             @ 005cfdcc  body=100, c=1/4
//   FUN_005cfe3c             @ 005cfe3c  body=12, c=1/1
//   FUN_005cfe48             @ 005cfe48  body=100, c=1/4
//   FUN_005cfeb8             @ 005cfeb8  body=12, c=1/1
//   FUN_005cfec4             @ 005cfec4  body=100, c=1/4
//   FUN_005cff34             @ 005cff34  body=12, c=1/1
//   FUN_005cff40             @ 005cff40  body=100, c=1/4
//   FUN_005cffb0             @ 005cffb0  body=12, c=1/1
//   FUN_005cffbc             @ 005cffbc  body=100, c=1/4
//
// =============================================================== //

// --- FUN_005c01fc  @005c01fc  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cf824


void FUN_005c01fc(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x198));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x198));
    return;
  }
  _System_LStrAsg(param_2,
                  "uniform sampler2D texUnit0;\r\nuniform sampler2D texUnit1;\r\nuniform sampler2D texUnit2;\r\nuniform float blurOpacity;\r\nuniform float hdrIntencity;\r\nuniform vec4 mulColor;\r\nuniform float brightMax;\r\nuniform float bright;\r\nuniform float saturate;\r\nuniform float contrast;\r\nuniform float avgLumR;\r\nuniform float avgLumG;\r\nuniform float avgLumB;\r\nuniform float afterBlur;\r\nuniform float vignetteInner;\r\nuniform float vignetteOuter;\r\nuniform float vignetteAdjust;\r\nuniform sampler2D colorCurveSampler;\r\nuniform float fade;\r\nfloat vignette(vec2 pos, float inner, float outer)\r\n{\r\n   float r=length(pos);\r\n   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n   return r;\r\n}\r\nvec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n{\r\n   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n   vec3 brtcolor=color*brt;\r\n   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n   vec3 concolor=mix(avglumin, satcolor, con);\r\n   return concolor;\r\n}\r\nvoid main()\r\n{\r\n   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n   color0+=color1*blurOpacity;\r\n   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n   color0*=yd/vignetteAdjust+color2*mulColor;\r\n   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n   color0=mix(color0, color1, vec4(afterBlur));\r\n   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n   vec3 newcolor=vec3(red, grn, blu);\r\n   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n   gl_FragColor=vec4(rescolor, 1.0);\r\n}"
                 );
  return;
}


// --- FUN_005c09d8  @005c09d8  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cf89c


void FUN_005c09d8(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x19c));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x19c));
    return;
  }
  _System_LStrAsg(param_2,
                  "uniform sampler2D texUnit0;\r\nuniform sampler2D texUnit1;\r\nuniform sampler2D texUnit2;\r\nuniform sampler2D texUnit3;\r\nuniform float blurOpacity;\r\nuniform float hdrIntencity;\r\nuniform vec4 mulColor;\r\nuniform float brightMax;\r\nuniform float focalLength;\r\nuniform float focalDNear;\r\nuniform float focalDFar;\r\nfloat getDepth(vec2 coord)\r\n{\r\n   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n}\r\nvoid main()\r\n{\r\n   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n   float depth=getDepth(gl_TexCoord[3].xy);\r\n   if (depth>=focalLength)\r\n   {\r\n      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n      color0=mix(color0, color1, bluramount);\r\n   }\r\n   color0+=color1*blurOpacity;\r\n   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n   color0*=yd+color2*mulColor;\r\n   gl_FragColor=color0;\r\n}"
                 );
  return;
}


// --- FUN_005c0dfc  @005c0dfc  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cf914


void FUN_005c0dfc(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1a0));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1a0));
    return;
  }
  _System_LStrAsg(param_2,
                  "uniform sampler2D texUnit0;\r\nuniform sampler2D texUnit1;\r\nuniform sampler2D texUnit2;\r\nuniform sampler2D texUnit3;\r\nuniform float blurOpacity;\r\nuniform float hdrIntencity;\r\nuniform vec4 mulColor;\r\nuniform float brightMax;\r\nuniform float focalLength;\r\nuniform float focalDNear;\r\nuniform float focalDFar;\r\nuniform float bright;\r\nuniform float saturate;\r\nuniform float contrast;\r\nuniform float avgLumR;\r\nuniform float avgLumG;\r\nuniform float avgLumB;\r\nuniform float afterBlur;\r\nuniform float vignetteInner;\r\nuniform float vignetteOuter;\r\nuniform float vignetteAdjust;\r\nfloat vignette(vec2 pos, float inner, float outer)\r\n{\r\n   float r=length(pos);\r\n   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n   return r;\r\n}\r\nvec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n{\r\n   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n   vec3 brtcolor=color*brt;\r\n   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n   vec3 concolor=mix(avglumin, satcolor, con);\r\n   return concolor;\r\n}\r\nfloat getDepth(vec2 coord)\r\n{\r\n   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n}\r\nvoid main()\r\n{\r\n   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n   float depth=getDepth(gl_TexCoord[3].xy);\r\n   if (depth>=focalLength)\r\n   {\r\n      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n      color0=mix(color0, color1, bluramount);\r\n   }\r\n   color0+=color1*blurOpacity;\r\n   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n   color0*=yd/vignetteAdjust+color2*mulColor;\r\n   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n   color0=mix(color0, color1, vec4(afterBlur));\r\n   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n   gl_FragColor=color0;\r\n}"
                 );
  return;
}


// --- FUN_005c1630  @005c1630  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cf98c


void FUN_005c1630(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1a4));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1a4));
    return;
  }
  _System_LStrAsg(param_2,
                  "uniform sampler2D texUnit0;\r\nuniform sampler2D texUnit1;\r\nuniform sampler2D texUnit2;\r\nuniform sampler2D texUnit3;\r\nuniform float blurOpacity;\r\nuniform float hdrIntencity;\r\nuniform vec4 mulColor;\r\nuniform float brightMax;\r\nuniform float focalLength;\r\nuniform float focalDNear;\r\nuniform float focalDFar;\r\nuniform sampler2D colorCurveSampler;\r\nuniform float fade;\r\nfloat getDepth(vec2 coord)\r\n{\r\n   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n}\r\nvoid main()\r\n{\r\n   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n   float depth=getDepth(gl_TexCoord[3].xy);\r\n   if (depth>=focalLength)\r\n   {\r\n      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n      color0=mix(color0, color1, bluramount);\r\n   }\r\n   color0+=color1*blurOpacity;\r\n   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n   color0*=yd+color2*mulColor;\r\n   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n   vec3 newcolor=vec3(red, grn, blu);\r\n   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n   gl_FragColor=vec4(rescolor, 1.0);\r\n}"
                 );
  return;
}


// --- FUN_005c1bbc  @005c1bbc  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfa04


void FUN_005c1bbc(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1a8));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1a8));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c1bf8);
  return;
}


// --- FUN_005c255c  @005c255c  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfa7c


void FUN_005c255c(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1ac));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1ac));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c2598);
  return;
}


// --- FUN_005c30b8  @005c30b8  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfaf4


void FUN_005c30b8(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1b0));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1b0));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c30f4);
  return;
}


// --- FUN_005c4028  @005c4028  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfb6c


void FUN_005c4028(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1b4));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1b4));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c4064);
  return;
}


// --- FUN_005c4cf0  @005c4cf0  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfbe4


void FUN_005c4cf0(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1b8));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1b8));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c4d2c);
  return;
}


// --- FUN_005c5dcc  @005c5dcc  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfc5c


void FUN_005c5dcc(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1bc));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1bc));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c5e08);
  return;
}


// --- FUN_005c6a70  @005c6a70  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfcd4


void FUN_005c6a70(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1c0));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1c0));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c6aac);
  return;
}


// --- FUN_005c7b28  @005c7b28  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfd50


void FUN_005c7b28(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1c4));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1c4));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c7b64);
  return;
}


// --- FUN_005c8938  @005c8938  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfdcc


void FUN_005c8938(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1c8));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1c8));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c8974);
  return;
}


// --- FUN_005c9b5c  @005c9b5c  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfe48


void FUN_005c9b5c(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1cc));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1cc));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005c9b98);
  return;
}


// --- FUN_005caf24  @005caf24  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cfec4


void FUN_005caf24(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1d0));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1d0));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005caf60);
  return;
}


// --- FUN_005cc700  @005cc700  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cff40


void FUN_005cc700(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1d4));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1d4));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005cc73c);
  return;
}


// --- FUN_005cdc34  @005cdc34  body=52  c=1/2 ---
//   callees: _System_LStrAsg, _System_LStrLen
//   callers: FUN_005cffbc


void FUN_005cdc34(int param_1,char **param_2)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(*(undefined4 *)(param_1 + 0x1d8));
  if (0 < iVar1) {
    _System_LStrAsg(param_2,*(char **)(param_1 + 0x1d8));
    return;
  }
  _System_LStrAsg(param_2,&DAT_005cdc70);
  return;
}


// --- FUN_005cf578  @005cf578  body=259  c=20/8 ---
//   callees: FUN_004b03b8, FUN_004c05e0, FUN_004c0c9c, FUN_004c0eb4, FUN_004c0ee8, FUN_00848410, _System_IntfCopy, _System_LStrArrayClr
//   callers: FUN_005cf6bc, FUN_005cf734, FUN_005cf7ac, FUN_005cf824, FUN_005cf89c, FUN_005cf914, FUN_005cf98c, FUN_005cfa04, ... +12 more


void FUN_005cf578(undefined4 param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  int *local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_005cf693;
  puStack_28 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = &puStack_28;
  puVar1 = &stack0xfffffffc;
  local_8 = param_2;
  if (*param_2 == 0) {
    puStack_2c = (undefined1 *)0x5cf5b1;
    iVar3 = FUN_004c05e0(&PTR_LAB_004bf700,1,1);
    *local_8 = iVar3;
    puStack_2c = (undefined1 *)0x5cf5c0;
    _System_IntfCopy(&local_c,param_3);
    puStack_2c = (undefined1 *)0x5cf5cb;
    _System_IntfCopy(&local_10,param_4);
    puStack_2c = (undefined1 *)0x5cf5d3;
    FUN_00848410(&local_c);
    puStack_2c = (undefined1 *)0x5cf5db;
    FUN_00848410(&local_10);
    puStack_30 = &LAB_005cf60a;
    puStack_34 = (undefined1 *)*in_FS_OFFSET;
    *in_FS_OFFSET = &puStack_34;
    uStack_38 = 0;
    puStack_2c = &stack0xfffffffc;
    FUN_004c0c9c(*local_8,&PTR_LAB_004bf614,local_c);
    *in_FS_OFFSET = uStack_38;
    puStack_34 = &LAB_005cf647;
    uStack_38 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_38;
    puStack_30 = &stack0xfffffffc;
    FUN_004c0c9c(*local_8,&PTR_LAB_004bf688,local_10);
    puVar1 = puStack_34;
    *in_FS_OFFSET = 0;
    puStack_34 = (undefined1 *)0x5cf65d;
    cVar2 = FUN_004c0eb4(*local_8,0,puVar1);
    if (cVar2 != '\0') {
      puStack_34 = (undefined1 *)0x5cf66b;
      cVar2 = FUN_004c0ee8(*local_8);
      puVar1 = puStack_20;
      if (cVar2 != '\0') goto LAB_005cf678;
    }
    puStack_34 = (undefined1 *)0x5cf678;
    FUN_004b03b8();
    puVar1 = puStack_20;
  }
LAB_005cf678:
  puStack_20 = puVar1;
  *in_FS_OFFSET = puStack_30;
  puStack_28 = &LAB_005cf69a;
  puStack_2c = (undefined1 *)0x5cf692;
  _System_LStrArrayClr(&local_10,2);
  return;
}


// --- FUN_005cf6a4  @005cf6a4  body=23  c=20/0 ---
//   callers: FUN_005cf728, FUN_005cf7a0, FUN_005cf818, FUN_005cf890, FUN_005cf908, FUN_005cf980, FUN_005cf9f8, FUN_005cfa70, ... +12 more


void FUN_005cf6a4(undefined4 param_1,int *param_2)

{
  if (*param_2 != 0) {
    (**(code **)(*(int *)*param_2 + -4))((int *)*param_2,1);
  }
  *param_2 = 0;
  return;
}


// --- FUN_005cf6bc  @005cf6bc  body=94  c=1/4 ---
//   callees: FUN_005be1a8, FUN_005bf568, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf6bc(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf71a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x4c) == 0) {
    FUN_005bf568(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be1a8(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x4c,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf721;
  uStack_1c = 0x5cf719;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf728  @005cf728  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf728(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x4c);
  return;
}


// --- FUN_005cf734  @005cf734  body=94  c=1/4 ---
//   callees: FUN_005be288, FUN_005bf7c4, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf734(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf792;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x50) == 0) {
    FUN_005bf7c4(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be288(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x50,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf799;
  uStack_1c = 0x5cf791;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf7a0  @005cf7a0  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf7a0(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x50);
  return;
}


// --- FUN_005cf7ac  @005cf7ac  body=94  c=1/4 ---
//   callees: FUN_005be368, FUN_005bfe34, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf7ac(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf80a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x54) == 0) {
    FUN_005bfe34(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be368(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x54,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf811;
  uStack_1c = 0x5cf809;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf818  @005cf818  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf818(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x54);
  return;
}


// --- FUN_005cf824  @005cf824  body=94  c=1/4 ---
//   callees: FUN_005be448, FUN_005c01fc, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf824(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf882;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x58) == 0) {
    FUN_005c01fc(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be448(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x58,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf889;
  uStack_1c = 0x5cf881;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf890  @005cf890  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf890(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x58);
  return;
}


// --- FUN_005cf89c  @005cf89c  body=94  c=1/4 ---
//   callees: FUN_005be528, FUN_005c09d8, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf89c(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf8fa;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x5c) == 0) {
    FUN_005c09d8(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be528(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x5c,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf901;
  uStack_1c = 0x5cf8f9;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf908  @005cf908  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf908(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x5c);
  return;
}


// --- FUN_005cf914  @005cf914  body=94  c=1/4 ---
//   callees: FUN_005be62c, FUN_005c0dfc, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf914(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf972;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x60) == 0) {
    FUN_005c0dfc(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be62c(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x60,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf979;
  uStack_1c = 0x5cf971;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf980  @005cf980  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf980(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x60);
  return;
}


// --- FUN_005cf98c  @005cf98c  body=94  c=1/4 ---
//   callees: FUN_005be730, FUN_005c1630, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cf98c(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cf9ea;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 100) == 0) {
    FUN_005c1630(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be730(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 100,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cf9f1;
  uStack_1c = 0x5cf9e9;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cf9f8  @005cf9f8  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cf9f8(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 100);
  return;
}


// --- FUN_005cfa04  @005cfa04  body=94  c=1/4 ---
//   callees: FUN_005be834, FUN_005c1bbc, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfa04(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfa62;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x68) == 0) {
    FUN_005c1bbc(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be834(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x68,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfa69;
  uStack_1c = 0x5cfa61;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfa70  @005cfa70  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfa70(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x68);
  return;
}


// --- FUN_005cfa7c  @005cfa7c  body=94  c=1/4 ---
//   callees: FUN_005be938, FUN_005c255c, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfa7c(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfada;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x6c) == 0) {
    FUN_005c255c(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005be938(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x6c,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfae1;
  uStack_1c = 0x5cfad9;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfae8  @005cfae8  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfae8(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x6c);
  return;
}


// --- FUN_005cfaf4  @005cfaf4  body=94  c=1/4 ---
//   callees: FUN_005bea3c, FUN_005c30b8, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfaf4(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfb52;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x70) == 0) {
    FUN_005c30b8(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bea3c(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x70,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfb59;
  uStack_1c = 0x5cfb51;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfb60  @005cfb60  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfb60(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x70);
  return;
}


// --- FUN_005cfb6c  @005cfb6c  body=94  c=1/4 ---
//   callees: FUN_005beb40, FUN_005c4028, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfb6c(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfbca;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x74) == 0) {
    FUN_005c4028(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005beb40(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x74,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfbd1;
  uStack_1c = 0x5cfbc9;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfbd8  @005cfbd8  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfbd8(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x74);
  return;
}


// --- FUN_005cfbe4  @005cfbe4  body=94  c=1/4 ---
//   callees: FUN_005bec44, FUN_005c4cf0, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfbe4(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfc42;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x78) == 0) {
    FUN_005c4cf0(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bec44(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x78,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfc49;
  uStack_1c = 0x5cfc41;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfc50  @005cfc50  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfc50(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x78);
  return;
}


// --- FUN_005cfc5c  @005cfc5c  body=94  c=1/4 ---
//   callees: FUN_005bed48, FUN_005c5dcc, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfc5c(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfcba;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x7c) == 0) {
    FUN_005c5dcc(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bed48(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x7c,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfcc1;
  uStack_1c = 0x5cfcb9;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfcc8  @005cfcc8  body=9  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfcc8(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x7c);
  return;
}


// --- FUN_005cfcd4  @005cfcd4  body=100  c=1/4 ---
//   callees: FUN_005bee4c, FUN_005c6a70, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfcd4(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfd38;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x80) == 0) {
    FUN_005c6a70(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bee4c(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x80,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfd3f;
  uStack_1c = 0x5cfd37;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfd44  @005cfd44  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfd44(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x80);
  return;
}


// --- FUN_005cfd50  @005cfd50  body=100  c=1/4 ---
//   callees: FUN_005bef50, FUN_005c7b28, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfd50(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfdb4;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x84) == 0) {
    FUN_005c7b28(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bef50(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x84,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfdbb;
  uStack_1c = 0x5cfdb3;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfdc0  @005cfdc0  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfdc0(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x84);
  return;
}


// --- FUN_005cfdcc  @005cfdcc  body=100  c=1/4 ---
//   callees: FUN_005bf054, FUN_005c8938, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfdcc(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfe30;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x88) == 0) {
    FUN_005c8938(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bf054(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x88,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfe37;
  uStack_1c = 0x5cfe2f;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfe3c  @005cfe3c  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfe3c(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x88);
  return;
}


// --- FUN_005cfe48  @005cfe48  body=100  c=1/4 ---
//   callees: FUN_005bf158, FUN_005c9b5c, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfe48(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cfeac;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x8c) == 0) {
    FUN_005c9b5c(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bf158(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x8c,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cfeb3;
  uStack_1c = 0x5cfeab;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cfeb8  @005cfeb8  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cfeb8(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x8c);
  return;
}


// --- FUN_005cfec4  @005cfec4  body=100  c=1/4 ---
//   callees: FUN_005bf25c, FUN_005caf24, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cfec4(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cff28;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x90) == 0) {
    FUN_005caf24(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bf25c(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x90,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cff2f;
  uStack_1c = 0x5cff27;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cff34  @005cff34  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cff34(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x90);
  return;
}


// --- FUN_005cff40  @005cff40  body=100  c=1/4 ---
//   callees: FUN_005bf360, FUN_005cc700, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cff40(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005cffa4;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x94) == 0) {
    FUN_005cc700(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bf360(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x94,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005cffab;
  uStack_1c = 0x5cffa3;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FUN_005cffb0  @005cffb0  body=12  c=1/1 ---
//   callees: FUN_005cf6a4
//   callers: FUN_005d00cc


void FUN_005cffb0(int param_1)

{
  FUN_005cf6a4(param_1,param_1 + 0x94);
  return;
}


// --- FUN_005cffbc  @005cffbc  body=100  c=1/4 ---
//   callees: FUN_005bf464, FUN_005cdc34, FUN_005cf578, _System_LStrArrayClr
//   callers: FUN_005d0038


void FUN_005cffbc(int param_1)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_005d0020;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = &stack0xfffffffc;
  if (*(int *)(param_1 + 0x98) == 0) {
    FUN_005cdc34(param_1,&local_8);
    uStack_20 = local_8;
    FUN_005bf464(param_1,&local_c);
    FUN_005cf578(param_1,param_1 + 0x98,local_c);
    puVar1 = puStack_14;
  }
  puStack_14 = puVar1;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_005d0027;
  uStack_1c = 0x5d001f;
  _System_LStrArrayClr(&local_c,2);
  return;
}


