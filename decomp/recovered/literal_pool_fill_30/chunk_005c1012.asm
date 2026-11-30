; Delphi linker layout generated from accepted bounds and ordered import declarations.
%macro D7_linker_align 1
%if %1 == 1
 nop
%elif %1 == 2
 db 0x8b, 0xc0 ; mov eax, eax
%elif %1 == 3
 lea eax, [byte eax+0]
%else
 %error invalid Delphi alignment
%endif
%endmacro
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x005c1012
; Explicit ModRM direction: NASM otherwise chooses a different, equivalent
; register-register opcode. Operands, not original encoded bytes, define ModRM.
%define c3_eax 0
%define c3_ecx 1
%define c3_edx 2
%define c3_ebx 3
%define c3_esp 4
%define c3_ebp 5
%define c3_esi 6
%define c3_edi 7
%define c3_al 0
%define c3_cl 1
%define c3_dl 2
%define c3_bl 3
%define c3_ah 4
%define c3_ch 5
%define c3_dh 6
%define c3_bh 7
%macro c3rr 3
    db %1, 0xc0 + ((c3_ %+ %2) << 3) + (c3_ %+ %3)
%endmacro
%macro c3_at 3+
    times %1 - ($-$$) db 0
    %3
    times (%1 + %2) - ($-$$) db 0
%endmacro
%macro opaque 3
    incbin "../opaque.bin", %2, %3
%endmacro
; Editable HDR GLSL: shaders/Fragment06.frag, VA 005C1012..005C1630
    db `\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
c3_at 0x61e, 1, push ebx ; VA=005C1630
c3_at 0x61f, 1, push esi ; VA=005C1631
c3_at 0x620, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C1632
c3_at 0x622, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C1634
c3_at 0x624, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005C1636
c3_at 0x62a, 5, call near 0x4056c0 ; VA=005C163C
c3_at 0x62f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C1641
c3_at 0x631, 2, jle short 0x5c1655 ; VA=005C1643
c3_at 0x633, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C1645
c3_at 0x635, 6, mov edx, dword [dword ebx + 0x1a4] ; VA=005C1647
c3_at 0x63b, 5, call near 0x405454 ; VA=005C164D
c3_at 0x640, 1, pop esi ; VA=005C1652
c3_at 0x641, 1, pop ebx ; VA=005C1653
c3_at 0x642, 1, ret ; VA=005C1654
c3_at 0x643, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C1655
c3_at 0x645, 5, mov edx, strict dword 0x5c166c ; VA=005C1657
c3_at 0x64a, 5, call near 0x405454 ; VA=005C165C
c3_at 0x64f, 1, pop esi ; VA=005C1661
c3_at 0x650, 1, pop ebx ; VA=005C1662
c3_at 0x651, 1, ret ; VA=005C1663
; Editable HDR GLSL: shaders/Fragment07.frag, VA 005C1664..005C1BBC
    dd -1, 1359
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
c3_at 0xbaa, 1, push ebx ; VA=005C1BBC
c3_at 0xbab, 1, push esi ; VA=005C1BBD
c3_at 0xbac, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C1BBE
c3_at 0xbae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C1BC0
c3_at 0xbb0, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005C1BC2
c3_at 0xbb6, 5, call near 0x4056c0 ; VA=005C1BC8
c3_at 0xbbb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C1BCD
c3_at 0xbbd, 2, jle short 0x5c1be1 ; VA=005C1BCF
c3_at 0xbbf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C1BD1
c3_at 0xbc1, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=005C1BD3
c3_at 0xbc7, 5, call near 0x405454 ; VA=005C1BD9
c3_at 0xbcc, 1, pop esi ; VA=005C1BDE
c3_at 0xbcd, 1, pop ebx ; VA=005C1BDF
c3_at 0xbce, 1, ret ; VA=005C1BE0
c3_at 0xbcf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C1BE1
c3_at 0xbd1, 5, mov edx, strict dword 0x5c1bf8 ; VA=005C1BE3
c3_at 0xbd6, 5, call near 0x405454 ; VA=005C1BE8
c3_at 0xbdb, 1, pop esi ; VA=005C1BED
c3_at 0xbdc, 1, pop ebx ; VA=005C1BEE
c3_at 0xbdd, 1, ret ; VA=005C1BEF
; Editable HDR GLSL: shaders/Fragment08.frag, VA 005C1BF0..005C255B
    dd -1, 2402
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00 ; Delphi literal-pool tail fill after the pool of 005C1BBC before FragmentSource09
c3_at 0x154a, 1, push ebx ; VA=005C255C
c3_at 0x154b, 1, push esi ; VA=005C255D
c3_at 0x154c, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C255E
c3_at 0x154e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C2560
c3_at 0x1550, 6, mov eax, dword [dword ebx + 0x1ac] ; VA=005C2562
c3_at 0x1556, 5, call near 0x4056c0 ; VA=005C2568
c3_at 0x155b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C256D
c3_at 0x155d, 2, jle short 0x5c2581 ; VA=005C256F
c3_at 0x155f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C2571
c3_at 0x1561, 6, mov edx, dword [dword ebx + 0x1ac] ; VA=005C2573
c3_at 0x1567, 5, call near 0x405454 ; VA=005C2579
c3_at 0x156c, 1, pop esi ; VA=005C257E
c3_at 0x156d, 1, pop ebx ; VA=005C257F
c3_at 0x156e, 1, ret ; VA=005C2580
c3_at 0x156f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C2581
c3_at 0x1571, 5, mov edx, strict dword 0x5c2598 ; VA=005C2583
c3_at 0x1576, 5, call near 0x405454 ; VA=005C2588
c3_at 0x157b, 1, pop esi ; VA=005C258D
c3_at 0x157c, 1, pop ebx ; VA=005C258E
c3_at 0x157d, 1, ret ; VA=005C258F
; Editable HDR GLSL: shaders/Fragment09.frag, VA 005C2590..005C30B7
    dd -1, 2846
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   float ao=ssao();\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
    db 0x00 ; Delphi literal-pool tail fill after the pool of 005C255C before FragmentSource10
c3_at 0x20a6, 1, push ebx ; VA=005C30B8
c3_at 0x20a7, 1, push esi ; VA=005C30B9
c3_at 0x20a8, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C30BA
c3_at 0x20aa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C30BC
c3_at 0x20ac, 6, mov eax, dword [dword ebx + 0x1b0] ; VA=005C30BE
c3_at 0x20b2, 5, call near 0x4056c0 ; VA=005C30C4
c3_at 0x20b7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C30C9
c3_at 0x20b9, 2, jle short 0x5c30dd ; VA=005C30CB
c3_at 0x20bb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C30CD
c3_at 0x20bd, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005C30CF
c3_at 0x20c3, 5, call near 0x405454 ; VA=005C30D5
c3_at 0x20c8, 1, pop esi ; VA=005C30DA
c3_at 0x20c9, 1, pop ebx ; VA=005C30DB
c3_at 0x20ca, 1, ret ; VA=005C30DC
c3_at 0x20cb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C30DD
c3_at 0x20cd, 5, mov edx, strict dword 0x5c30f4 ; VA=005C30DF
c3_at 0x20d2, 5, call near 0x405454 ; VA=005C30E4
c3_at 0x20d7, 1, pop esi ; VA=005C30E9
c3_at 0x20d8, 1, pop ebx ; VA=005C30EA
c3_at 0x20d9, 1, ret ; VA=005C30EB
; Editable HDR GLSL: shaders/Fragment10.frag, VA 005C30EC..005C4026
    dd -1, 3889
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   float ao=ssao();\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005C30B8 before FragmentSource11
c3_at 0x3016, 1, push ebx ; VA=005C4028
c3_at 0x3017, 1, push esi ; VA=005C4029
c3_at 0x3018, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C402A
c3_at 0x301a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C402C
c3_at 0x301c, 6, mov eax, dword [dword ebx + 0x1b4] ; VA=005C402E
c3_at 0x3022, 5, call near 0x4056c0 ; VA=005C4034
c3_at 0x3027, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C4039
c3_at 0x3029, 2, jle short 0x5c404d ; VA=005C403B
c3_at 0x302b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C403D
c3_at 0x302d, 6, mov edx, dword [dword ebx + 0x1b4] ; VA=005C403F
c3_at 0x3033, 5, call near 0x405454 ; VA=005C4045
c3_at 0x3038, 1, pop esi ; VA=005C404A
c3_at 0x3039, 1, pop ebx ; VA=005C404B
c3_at 0x303a, 1, ret ; VA=005C404C
c3_at 0x303b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C404D
c3_at 0x303d, 5, mov edx, strict dword 0x5c4064 ; VA=005C404F
c3_at 0x3042, 5, call near 0x405454 ; VA=005C4054
c3_at 0x3047, 1, pop esi ; VA=005C4059
c3_at 0x3048, 1, pop ebx ; VA=005C405A
c3_at 0x3049, 1, ret ; VA=005C405B
; Editable HDR GLSL: shaders/Fragment11.frag, VA 005C405C..005C4CEE
    dd -1, 3209
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   float ao=ssao();\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005C4028 before FragmentSource12
c3_at 0x3cde, 1, push ebx ; VA=005C4CF0
c3_at 0x3cdf, 1, push esi ; VA=005C4CF1
c3_at 0x3ce0, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C4CF2
c3_at 0x3ce2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C4CF4
c3_at 0x3ce4, 6, mov eax, dword [dword ebx + 0x1b8] ; VA=005C4CF6
c3_at 0x3cea, 5, call near 0x4056c0 ; VA=005C4CFC
c3_at 0x3cef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C4D01
c3_at 0x3cf1, 2, jle short 0x5c4d15 ; VA=005C4D03
c3_at 0x3cf3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C4D05
c3_at 0x3cf5, 6, mov edx, dword [dword ebx + 0x1b8] ; VA=005C4D07
c3_at 0x3cfb, 5, call near 0x405454 ; VA=005C4D0D
c3_at 0x3d00, 1, pop esi ; VA=005C4D12
c3_at 0x3d01, 1, pop ebx ; VA=005C4D13
c3_at 0x3d02, 1, ret ; VA=005C4D14
c3_at 0x3d03, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C4D15
c3_at 0x3d05, 5, mov edx, strict dword 0x5c4d2c ; VA=005C4D17
c3_at 0x3d0a, 5, call near 0x405454 ; VA=005C4D1C
c3_at 0x3d0f, 1, pop esi ; VA=005C4D21
c3_at 0x3d10, 1, pop ebx ; VA=005C4D22
c3_at 0x3d11, 1, ret ; VA=005C4D23
; Editable HDR GLSL: shaders/Fragment12.frag, VA 005C4D24..005C5DC9
    dd -1, 4252
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   float ao=ssao();\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005C4CF0 before FragmentSource13
c3_at 0x4dba, 1, push ebx ; VA=005C5DCC
c3_at 0x4dbb, 1, push esi ; VA=005C5DCD
c3_at 0x4dbc, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C5DCE
c3_at 0x4dbe, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C5DD0
c3_at 0x4dc0, 6, mov eax, dword [dword ebx + 0x1bc] ; VA=005C5DD2
c3_at 0x4dc6, 5, call near 0x4056c0 ; VA=005C5DD8
c3_at 0x4dcb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C5DDD
c3_at 0x4dcd, 2, jle short 0x5c5df1 ; VA=005C5DDF
c3_at 0x4dcf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C5DE1
c3_at 0x4dd1, 6, mov edx, dword [dword ebx + 0x1bc] ; VA=005C5DE3
c3_at 0x4dd7, 5, call near 0x405454 ; VA=005C5DE9
c3_at 0x4ddc, 1, pop esi ; VA=005C5DEE
c3_at 0x4ddd, 1, pop ebx ; VA=005C5DEF
c3_at 0x4dde, 1, ret ; VA=005C5DF0
c3_at 0x4ddf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C5DF1
c3_at 0x4de1, 5, mov edx, strict dword 0x5c5e08 ; VA=005C5DF3
c3_at 0x4de6, 5, call near 0x405454 ; VA=005C5DF8
c3_at 0x4deb, 1, pop esi ; VA=005C5DFD
c3_at 0x4dec, 1, pop ebx ; VA=005C5DFE
c3_at 0x4ded, 1, ret ; VA=005C5DFF
; Editable HDR GLSL: shaders/Fragment13.frag, VA 005C5E00..005C6A70
    dd -1, 3175
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
c3_at 0x5a5e, 1, push ebx ; VA=005C6A70
c3_at 0x5a5f, 1, push esi ; VA=005C6A71
c3_at 0x5a60, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C6A72
c3_at 0x5a62, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C6A74
c3_at 0x5a64, 6, mov eax, dword [dword ebx + 0x1c0] ; VA=005C6A76
c3_at 0x5a6a, 5, call near 0x4056c0 ; VA=005C6A7C
c3_at 0x5a6f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C6A81
c3_at 0x5a71, 2, jle short 0x5c6a95 ; VA=005C6A83
c3_at 0x5a73, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C6A85
c3_at 0x5a75, 6, mov edx, dword [dword ebx + 0x1c0] ; VA=005C6A87
c3_at 0x5a7b, 5, call near 0x405454 ; VA=005C6A8D
c3_at 0x5a80, 1, pop esi ; VA=005C6A92
c3_at 0x5a81, 1, pop ebx ; VA=005C6A93
c3_at 0x5a82, 1, ret ; VA=005C6A94
c3_at 0x5a83, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C6A95
c3_at 0x5a85, 5, mov edx, strict dword 0x5c6aac ; VA=005C6A97
c3_at 0x5a8a, 5, call near 0x405454 ; VA=005C6A9C
c3_at 0x5a8f, 1, pop esi ; VA=005C6AA1
c3_at 0x5a90, 1, pop ebx ; VA=005C6AA2
c3_at 0x5a91, 1, ret ; VA=005C6AA3
; Editable HDR GLSL: shaders/Fragment14.frag, VA 005C6AA4..005C7B27
    dd -1, 4218
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
    db 0x00 ; Delphi literal-pool tail fill after the pool of 005C6A70 before FragmentSource15
c3_at 0x6b16, 1, push ebx ; VA=005C7B28
c3_at 0x6b17, 1, push esi ; VA=005C7B29
c3_at 0x6b18, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C7B2A
c3_at 0x6b1a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C7B2C
c3_at 0x6b1c, 6, mov eax, dword [dword ebx + 0x1c4] ; VA=005C7B2E
c3_at 0x6b22, 5, call near 0x4056c0 ; VA=005C7B34
c3_at 0x6b27, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C7B39
c3_at 0x6b29, 2, jle short 0x5c7b4d ; VA=005C7B3B
c3_at 0x6b2b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C7B3D
c3_at 0x6b2d, 6, mov edx, dword [dword ebx + 0x1c4] ; VA=005C7B3F
c3_at 0x6b33, 5, call near 0x405454 ; VA=005C7B45
c3_at 0x6b38, 1, pop esi ; VA=005C7B4A
c3_at 0x6b39, 1, pop ebx ; VA=005C7B4B
c3_at 0x6b3a, 1, ret ; VA=005C7B4C
c3_at 0x6b3b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C7B4D
c3_at 0x6b3d, 5, mov edx, strict dword 0x5c7b64 ; VA=005C7B4F
c3_at 0x6b42, 5, call near 0x405454 ; VA=005C7B54
c3_at 0x6b47, 1, pop esi ; VA=005C7B59
c3_at 0x6b48, 1, pop ebx ; VA=005C7B5A
c3_at 0x6b49, 1, ret ; VA=005C7B5B
; Editable HDR GLSL: shaders/Fragment15.frag, VA 005C7B5C..005C8937
    dd -1, 3538
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00 ; Delphi literal-pool tail fill after the pool of 005C7B28 before FragmentSource16
c3_at 0x7926, 1, push ebx ; VA=005C8938
c3_at 0x7927, 1, push esi ; VA=005C8939
c3_at 0x7928, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C893A
c3_at 0x792a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C893C
c3_at 0x792c, 6, mov eax, dword [dword ebx + 0x1c8] ; VA=005C893E
c3_at 0x7932, 5, call near 0x4056c0 ; VA=005C8944
c3_at 0x7937, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C8949
c3_at 0x7939, 2, jle short 0x5c895d ; VA=005C894B
c3_at 0x793b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C894D
c3_at 0x793d, 6, mov edx, dword [dword ebx + 0x1c8] ; VA=005C894F
c3_at 0x7943, 5, call near 0x405454 ; VA=005C8955
c3_at 0x7948, 1, pop esi ; VA=005C895A
c3_at 0x7949, 1, pop ebx ; VA=005C895B
c3_at 0x794a, 1, ret ; VA=005C895C
c3_at 0x794b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C895D
c3_at 0x794d, 5, mov edx, strict dword 0x5c8974 ; VA=005C895F
c3_at 0x7952, 5, call near 0x405454 ; VA=005C8964
c3_at 0x7957, 1, pop esi ; VA=005C8969
c3_at 0x7958, 1, pop ebx ; VA=005C896A
c3_at 0x7959, 1, ret ; VA=005C896B
; Editable HDR GLSL: shaders/Fragment16.frag, VA 005C896C..005C9B5A
    dd -1, 4581
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005C8938 before FragmentSource17
c3_at 0x8b4a, 1, push ebx ; VA=005C9B5C
c3_at 0x8b4b, 1, push esi ; VA=005C9B5D
c3_at 0x8b4c, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005C9B5E
c3_at 0x8b4e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005C9B60
c3_at 0x8b50, 6, mov eax, dword [dword ebx + 0x1cc] ; VA=005C9B62
c3_at 0x8b56, 5, call near 0x4056c0 ; VA=005C9B68
c3_at 0x8b5b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005C9B6D
c3_at 0x8b5d, 2, jle short 0x5c9b81 ; VA=005C9B6F
c3_at 0x8b5f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C9B71
c3_at 0x8b61, 6, mov edx, dword [dword ebx + 0x1cc] ; VA=005C9B73
c3_at 0x8b67, 5, call near 0x405454 ; VA=005C9B79
c3_at 0x8b6c, 1, pop esi ; VA=005C9B7E
c3_at 0x8b6d, 1, pop ebx ; VA=005C9B7F
c3_at 0x8b6e, 1, ret ; VA=005C9B80
c3_at 0x8b6f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005C9B81
c3_at 0x8b71, 5, mov edx, strict dword 0x5c9b98 ; VA=005C9B83
c3_at 0x8b76, 5, call near 0x405454 ; VA=005C9B88
c3_at 0x8b7b, 1, pop esi ; VA=005C9B8D
c3_at 0x8b7c, 1, pop ebx ; VA=005C9B8E
c3_at 0x8b7d, 1, ret ; VA=005C9B8F
; Editable HDR GLSL: shaders/Fragment17.frag, VA 005C9B90..005CAF22
    dd -1, 5001
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float ao=ssao();\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005C9B5C before FragmentSource18
c3_at 0x9f12, 1, push ebx ; VA=005CAF24
c3_at 0x9f13, 1, push esi ; VA=005CAF25
c3_at 0x9f14, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005CAF26
c3_at 0x9f16, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CAF28
c3_at 0x9f18, 6, mov eax, dword [dword ebx + 0x1d0] ; VA=005CAF2A
c3_at 0x9f1e, 5, call near 0x4056c0 ; VA=005CAF30
c3_at 0x9f23, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005CAF35
c3_at 0x9f25, 2, jle short 0x5caf49 ; VA=005CAF37
c3_at 0x9f27, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CAF39
c3_at 0x9f29, 6, mov edx, dword [dword ebx + 0x1d0] ; VA=005CAF3B
c3_at 0x9f2f, 5, call near 0x405454 ; VA=005CAF41
c3_at 0x9f34, 1, pop esi ; VA=005CAF46
c3_at 0x9f35, 1, pop ebx ; VA=005CAF47
c3_at 0x9f36, 1, ret ; VA=005CAF48
c3_at 0x9f37, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CAF49
c3_at 0x9f39, 5, mov edx, strict dword 0x5caf60 ; VA=005CAF4B
c3_at 0x9f3e, 5, call near 0x405454 ; VA=005CAF50
c3_at 0x9f43, 1, pop esi ; VA=005CAF55
c3_at 0x9f44, 1, pop ebx ; VA=005CAF56
c3_at 0x9f45, 1, ret ; VA=005CAF57
; Editable HDR GLSL: shaders/Fragment18.frag, VA 005CAF58..005CC6FD
    dd -1, 6044
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float ao=ssao();\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   gl_FragColor=color0;\r\n`
    db `}`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005CAF24 before FragmentSource19
c3_at 0xb6ee, 1, push ebx ; VA=005CC700
c3_at 0xb6ef, 1, push esi ; VA=005CC701
c3_at 0xb6f0, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005CC702
c3_at 0xb6f2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CC704
c3_at 0xb6f4, 6, mov eax, dword [dword ebx + 0x1d4] ; VA=005CC706
c3_at 0xb6fa, 5, call near 0x4056c0 ; VA=005CC70C
c3_at 0xb6ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005CC711
c3_at 0xb701, 2, jle short 0x5cc725 ; VA=005CC713
c3_at 0xb703, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CC715
c3_at 0xb705, 6, mov edx, dword [dword ebx + 0x1d4] ; VA=005CC717
c3_at 0xb70b, 5, call near 0x405454 ; VA=005CC71D
c3_at 0xb710, 1, pop esi ; VA=005CC722
c3_at 0xb711, 1, pop ebx ; VA=005CC723
c3_at 0xb712, 1, ret ; VA=005CC724
c3_at 0xb713, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CC725
c3_at 0xb715, 5, mov edx, strict dword 0x5cc73c ; VA=005CC727
c3_at 0xb71a, 5, call near 0x405454 ; VA=005CC72C
c3_at 0xb71f, 1, pop esi ; VA=005CC731
c3_at 0xb720, 1, pop ebx ; VA=005CC732
c3_at 0xb721, 1, ret ; VA=005CC733
; Editable HDR GLSL: shaders/Fragment19.frag, VA 005CC734..005CDC31
    dd -1, 5364
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float ao=ssao();\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd+color2*mulColor;\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005CC700 before FragmentSource20
c3_at 0xcc22, 1, push ebx ; VA=005CDC34
c3_at 0xcc23, 1, push esi ; VA=005CDC35
c3_at 0xcc24, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005CDC36
c3_at 0xcc26, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CDC38
c3_at 0xcc28, 6, mov eax, dword [dword ebx + 0x1d8] ; VA=005CDC3A
c3_at 0xcc2e, 5, call near 0x4056c0 ; VA=005CDC40
c3_at 0xcc33, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005CDC45
c3_at 0xcc35, 2, jle short 0x5cdc59 ; VA=005CDC47
c3_at 0xcc37, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CDC49
c3_at 0xcc39, 6, mov edx, dword [dword ebx + 0x1d8] ; VA=005CDC4B
c3_at 0xcc3f, 5, call near 0x405454 ; VA=005CDC51
c3_at 0xcc44, 1, pop esi ; VA=005CDC56
c3_at 0xcc45, 1, pop ebx ; VA=005CDC57
c3_at 0xcc46, 1, ret ; VA=005CDC58
c3_at 0xcc47, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005CDC59
c3_at 0xcc49, 5, mov edx, strict dword 0x5cdc70 ; VA=005CDC5B
c3_at 0xcc4e, 5, call near 0x405454 ; VA=005CDC60
c3_at 0xcc53, 1, pop esi ; VA=005CDC65
c3_at 0xcc54, 1, pop ebx ; VA=005CDC66
c3_at 0xcc55, 1, ret ; VA=005CDC67
; Editable HDR GLSL: shaders/Fragment20.frag, VA 005CDC68..005CF578
    dd -1, 6407
    db `#define PI 3.14159265\r\n`
    db `#define SAMPLES 3\r\n`
    db `#define RINGS 3\r\n`
    db `#vendor_ifdef ATI\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.0\r\n`
    db `#vendor_else\r\n`
    db `#define SSAO_BRIGHT_FACTOR 1.2\r\n`
    db `#vendor_endif\r\n`
    db `uniform sampler2D texUnit0;\r\n`
    db `uniform sampler2D texUnit1;\r\n`
    db `uniform sampler2D texUnit2;\r\n`
    db `uniform sampler2D texUnit3;\r\n`
    db `uniform float blurOpacity;\r\n`
    db `uniform float hdrIntencity;\r\n`
    db `uniform vec4 mulColor;\r\n`
    db `uniform float brightMax;\r\n`
    db `uniform float focalLength;\r\n`
    db `uniform float focalDNear;\r\n`
    db `uniform float focalDFar;\r\n`
    db `uniform vec2 viewPort;\r\n`
    db `uniform float bright;\r\n`
    db `uniform float saturate;\r\n`
    db `uniform float contrast;\r\n`
    db `uniform float avgLumR;\r\n`
    db `uniform float avgLumG;\r\n`
    db `uniform float avgLumB;\r\n`
    db `uniform float afterBlur;\r\n`
    db `uniform float vignetteInner;\r\n`
    db `uniform float vignetteOuter;\r\n`
    db `uniform float vignetteAdjust;\r\n`
    db `uniform sampler2D colorCurveSampler;\r\n`
    db `uniform float fade;\r\n`
    db `uniform vec2 ssaoNearFar;\r\n`
    db `uniform float ssaoCap;\r\n`
    db `uniform float ssaoMultiplier;\r\n`
    db `uniform float ssaoRange;\r\n`
    db `uniform float ssaoDepthTolerance;\r\n`
    db `uniform vec3 ssaoColor;\r\n`
    db `float vignette(vec2 pos, float inner, float outer)\r\n`
    db `{\r\n`
    db `   float r=length(pos);\r\n`
    db `   r=vignetteAdjust-smoothstep(inner, outer, r);\r\n`
    db `   return r;\r\n`
    db `}\r\n`
    db `vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)\r\n`
    db `{\r\n`
    db `   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);\r\n`
    db `   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);\r\n`
    db `   vec3 brtcolor=color*brt;\r\n`
    db `   vec3 intensity=vec3(dot(brtcolor, lumcoeff));\r\n`
    db `   vec3 satcolor=mix(intensity, brtcolor, sat);\r\n`
    db `   vec3 concolor=mix(avglumin, satcolor, con);\r\n`
    db `   return concolor;\r\n`
    db `}\r\n`
    db `float getDepth(vec2 coord)\r\n`
    db `{\r\n`
    db `   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));\r\n`
    db `}\r\n`
    db `vec2 ssaoRand(in vec2 coord)\r\n`
    db `{\r\n`
    db `   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));\r\n`
    db `   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));\r\n`
    db `   return vec2(noisex, noisey)*0.007;\r\n`
    db `}\r\n`
    db `float ssaoDepth(in vec2 coord)\r\n`
    db `{\r\n`
    db `   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));\r\n`
    db `}\r\n`
    db `float ssaoCompareDepths(in float depth1, in float depth2)\r\n`
    db `{\r\n`
    db `   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));\r\n`
    db `   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;\r\n`
    db `}\r\n`
    db `float ssao()\r\n`
    db `{\r\n`
    db `   float depth=ssaoDepth(gl_TexCoord[3].st);\r\n`
    db `   float aspect=viewPort.x/viewPort.y;\r\n`
    db `   vec2 noise=ssaoRand(gl_TexCoord[3].st);\r\n`
    db `   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));\r\n`
    db `   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));\r\n`
    db `   float pw, ph, ao, s, d;\r\n`
    db `   for (int i=-RINGS; i<RINGS; i+=1)\r\n`
    db `   {\r\n`
    db `      for (int j=-SAMPLES; j<SAMPLES; j+=1)\r\n`
    db `      {\r\n`
    db `         float step=PI*2.0/float(SAMPLES*i);\r\n`
    db `         pw=(cos(float(j)*step)*float(i));\r\n`
    db `         ph=(sin(float(j)*step)*float(i))*aspect;\r\n`
    db `         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));\r\n`
    db `         ao+=ssaoCompareDepths(depth, d);\r\n`
    db `         s+=1.0;\r\n`
    db `      }\r\n`
    db `   }\r\n`
    db `   ao/=s;\r\n`
    db `   ao=1.0-ao;\r\n`
    db `   return ao;\r\n`
    db `}\r\n`
    db `vec4 fxaa(in sampler2D buf, in vec2 coord)\r\n`
    db `{\r\n`
    db `   const float FXAA_SUBPIX_SHIFT=0.0;\r\n`
    db `   const float FXAA_EDGE_SENS=1.0/64.0;\r\n`
    db `   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);\r\n`
    db `   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));\r\n`
    db `   vec2 c_nw=coord_zw;\r\n`
    db `   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);\r\n`
    db `   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);\r\n`
    db `   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);\r\n`
    db `   float d_nw=getDepth(c_nw);\r\n`
    db `   float d_ne=getDepth(c_ne);\r\n`
    db `   float d_sw=getDepth(c_sw);\r\n`
    db `   float d_se=getDepth(c_se);\r\n`
    db `   float d_m =getDepth(coord);\r\n`
    db `   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;\r\n`
    db `   float d_diff=d_m-d_av;\r\n`
    db `   if (d_diff<FXAA_EDGE_SENS)\r\n`
    db `   {\r\n`
    db `      return texture2D(buf, coord);\r\n`
    db `   }\r\n`
    db `   const float FXAA_SPAN_MAX   = 8.0;\r\n`
    db `   const float FXAA_REDUCE_MUL = 0.0;\r\n`
    db `   const float FXAA_REDUCE_MIN = 1.0/128.0;\r\n`
    db `   vec3  luma=vec3(0.299, 0.587, 0.114);\r\n`
    db `   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);\r\n`
    db `   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);\r\n`
    db `   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);\r\n`
    db `   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);\r\n`
    db `   float luma_m =dot(texture2D(buf, coord).xyz, luma);\r\n`
    db `   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));\r\n`
    db `   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));\r\n`
    db `   vec2 dir;\r\n`
    db `   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));\r\n`
    db `   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));\r\n`
    db `   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);\r\n`
    db `   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);\r\n`
    db `   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirmin))/viewPort;\r\n`
    db `   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(2.0/3.0-0.5)).xyz);\r\n`
    db `   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*(3.0/3.0-0.5)).xyz);\r\n`
    db `   float luma_b=dot(rgb_b, luma);\r\n`
    db `   if((luma_b<lumamin)||(luma_b>lumamax))\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_a, 1.0);\r\n`
    db `   }\r\n`
    db `   else\r\n`
    db `   {\r\n`
    db `      return vec4(rgb_b, 1.0);\r\n`
    db `   }\r\n`
    db `}\r\n`
    db `void main()\r\n`
    db `{\r\n`
    db `   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);\r\n`
    db `   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);\r\n`
    db `   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);\r\n`
    db `   float ao=ssao();\r\n`
    db `   float depth=getDepth(gl_TexCoord[3].xy);\r\n`
    db `   if (depth>=focalLength)\r\n`
    db `   {\r\n`
    db `      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);\r\n`
    db `      color0=mix(color0, color1, bluramount);\r\n`
    db `   }\r\n`
    db `   color0+=color1*blurOpacity;\r\n`
    db `   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);\r\n`
    db `   color0*=yd/vignetteAdjust+color2*mulColor;\r\n`
    db `   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);\r\n`
    db `   color0=mix(color0, color1, vec4(afterBlur));\r\n`
    db `   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;\r\n`
    db `   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;\r\n`
    db `   color0*=vignette(crd, vignetteInner, vignetteOuter);\r\n`
    db `   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;\r\n`
    db `   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;\r\n`
    db `   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;\r\n`
    db `   vec3 newcolor=vec3(red, grn, blu);\r\n`
    db `   vec3 rescolor=mix(color0.xyz, newcolor, fade);\r\n`
    db `   gl_FragColor=vec4(rescolor, 1.0);\r\n`
    db `}`
    db 0
c3_at 0xe566, 1, push ebp ; VA=005CF578
c3_at 0xe567, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF579
c3_at 0xe569, 2, push strict byte 0 ; VA=005CF57B
c3_at 0xe56b, 2, push strict byte 0 ; VA=005CF57D
c3_at 0xe56d, 2, push strict byte 0 ; VA=005CF57F
c3_at 0xe56f, 1, push ebx ; VA=005CF581
c3_at 0xe570, 1, push esi ; VA=005CF582
c3_at 0xe571, 1, push edi ; VA=005CF583
c3_at 0xe572, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=005CF584
c3_at 0xe574, 3, mov dword [byte ebp - 4], edx ; VA=005CF586
c3_at 0xe577, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF589
c3_at 0xe579, 1, push ebp ; VA=005CF58B
c3_at 0xe57a, 5, push strict dword 0x5cf693 ; VA=005CF58C
c3_at 0xe57f, 3, push dword fs:[eax] ; VA=005CF591
c3_at 0xe582, 3, mov dword fs:[eax], esp ; VA=005CF594
c3_at 0xe585, 3, mov eax, dword [byte ebp - 4] ; VA=005CF597
c3_at 0xe588, 3, cmp dword [eax], strict byte 0 ; VA=005CF59A
c3_at 0xe58b, 6, jne near 0x5cf678 ; VA=005CF59D
c3_at 0xe591, 2, mov cl, strict byte 1 ; VA=005CF5A3
c3_at 0xe593, 2, mov dl, strict byte 1 ; VA=005CF5A5
c3_at 0xe595, 5, mov eax, dword [dword 0x4bf6b4] ; VA=005CF5A7
c3_at 0xe59a, 5, call near 0x4c05e0 ; VA=005CF5AC
c3_at 0xe59f, 3, mov edx, dword [byte ebp - 4] ; VA=005CF5B1
c3_at 0xe5a2, 2, mov dword [edx], eax ; VA=005CF5B4
c3_at 0xe5a4, 3, lea eax, [byte ebp - 8] ; VA=005CF5B6
c3_at 0xe5a7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005CF5B9
c3_at 0xe5a9, 5, call near 0x405498 ; VA=005CF5BB
c3_at 0xe5ae, 3, lea eax, [byte ebp - 0xc] ; VA=005CF5C0
c3_at 0xe5b1, 3, mov edx, dword [byte ebp + 8] ; VA=005CF5C3
c3_at 0xe5b4, 5, call near 0x405498 ; VA=005CF5C6
c3_at 0xe5b9, 3, lea eax, [byte ebp - 8] ; VA=005CF5CB
c3_at 0xe5bc, 5, call near 0x848410 ; VA=005CF5CE
c3_at 0xe5c1, 3, lea eax, [byte ebp - 0xc] ; VA=005CF5D3
c3_at 0xe5c4, 5, call near 0x848410 ; VA=005CF5D6
c3_at 0xe5c9, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005CF5DB
c3_at 0xe5cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF5DD
c3_at 0xe5cd, 1, push ebp ; VA=005CF5DF
c3_at 0xe5ce, 5, push strict dword 0x5cf60a ; VA=005CF5E0
c3_at 0xe5d3, 3, push dword fs:[eax] ; VA=005CF5E5
c3_at 0xe5d6, 3, mov dword fs:[eax], esp ; VA=005CF5E8
c3_at 0xe5d9, 2, push strict byte 0 ; VA=005CF5EB
c3_at 0xe5db, 3, mov eax, dword [byte ebp - 4] ; VA=005CF5ED
c3_at 0xe5de, 2, mov eax, dword [eax] ; VA=005CF5F0
c3_at 0xe5e0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF5F2
c3_at 0xe5e3, 6, mov edx, dword [dword 0x4bf5c8] ; VA=005CF5F5
c3_at 0xe5e9, 5, call near 0x4c0c9c ; VA=005CF5FB
c3_at 0xe5ee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF600
c3_at 0xe5f0, 1, pop edx ; VA=005CF602
c3_at 0xe5f1, 1, pop ecx ; VA=005CF603
c3_at 0xe5f2, 1, pop ecx ; VA=005CF604
c3_at 0xe5f3, 3, mov dword fs:[eax], edx ; VA=005CF605
c3_at 0xe5f6, 2, jmp short 0x5cf616 ; VA=005CF608
opaque 0xe5f8, 0x1cea0a, 0xc
c3_at 0xe604, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF616
c3_at 0xe606, 1, push ebp ; VA=005CF618
c3_at 0xe607, 5, push strict dword 0x5cf647 ; VA=005CF619
c3_at 0xe60c, 3, push dword fs:[eax] ; VA=005CF61E
c3_at 0xe60f, 3, mov dword fs:[eax], esp ; VA=005CF621
c3_at 0xe612, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005CF624
c3_at 0xe614, 2, jne short 0x5cf63d ; VA=005CF626
c3_at 0xe616, 2, push strict byte 0 ; VA=005CF628
c3_at 0xe618, 3, mov eax, dword [byte ebp - 4] ; VA=005CF62A
c3_at 0xe61b, 2, mov eax, dword [eax] ; VA=005CF62D
c3_at 0xe61d, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005CF62F
c3_at 0xe620, 6, mov edx, dword [dword 0x4bf63c] ; VA=005CF632
c3_at 0xe626, 5, call near 0x4c0c9c ; VA=005CF638
c3_at 0xe62b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF63D
c3_at 0xe62d, 1, pop edx ; VA=005CF63F
c3_at 0xe62e, 1, pop ecx ; VA=005CF640
c3_at 0xe62f, 1, pop ecx ; VA=005CF641
c3_at 0xe630, 3, mov dword fs:[eax], edx ; VA=005CF642
c3_at 0xe633, 2, jmp short 0x5cf653 ; VA=005CF645
opaque 0xe635, 0x1cea47, 0xc
c3_at 0xe641, 3, mov eax, dword [byte ebp - 4] ; VA=005CF653
c3_at 0xe644, 2, mov eax, dword [eax] ; VA=005CF656
c3_at 0xe646, 5, call near 0x4c0eb4 ; VA=005CF658
c3_at 0xe64b, 2, c3rr 0x84, al, al ; test al, al ; VA=005CF65D
c3_at 0xe64d, 2, je short 0x5cf673 ; VA=005CF65F
c3_at 0xe64f, 3, mov eax, dword [byte ebp - 4] ; VA=005CF661
c3_at 0xe652, 2, mov eax, dword [eax] ; VA=005CF664
c3_at 0xe654, 5, call near 0x4c0ee8 ; VA=005CF666
c3_at 0xe659, 2, c3rr 0x84, al, al ; test al, al ; VA=005CF66B
c3_at 0xe65b, 2, je short 0x5cf673 ; VA=005CF66D
c3_at 0xe65d, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005CF66F
c3_at 0xe65f, 2, je short 0x5cf678 ; VA=005CF671
c3_at 0xe661, 5, call near 0x4b03b8 ; VA=005CF673
c3_at 0xe666, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF678
c3_at 0xe668, 1, pop edx ; VA=005CF67A
c3_at 0xe669, 1, pop ecx ; VA=005CF67B
c3_at 0xe66a, 1, pop ecx ; VA=005CF67C
c3_at 0xe66b, 3, mov dword fs:[eax], edx ; VA=005CF67D
c3_at 0xe66e, 5, push strict dword 0x5cf69a ; VA=005CF680
c3_at 0xe673, 3, lea eax, [byte ebp - 0xc] ; VA=005CF685
c3_at 0xe676, 5, mov edx, strict dword 2 ; VA=005CF688
c3_at 0xe67b, 5, call near 0x405424 ; VA=005CF68D
c3_at 0xe680, 1, ret ; VA=005CF692
opaque 0xe681, 0x1cea93, 0x11
c3_at 0xe692, 1, push ebx ; VA=005CF6A4
c3_at 0xe693, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005CF6A5
c3_at 0xe695, 3, cmp dword [ebx], strict byte 0 ; VA=005CF6A7
c3_at 0xe698, 2, je short 0x5cf6b5 ; VA=005CF6AA
c3_at 0xe69a, 2, mov eax, dword [ebx] ; VA=005CF6AC
c3_at 0xe69c, 2, mov dl, strict byte 1 ; VA=005CF6AE
c3_at 0xe69e, 2, mov ecx, dword [eax] ; VA=005CF6B0
c3_at 0xe6a0, 3, call dword [byte ecx - 4] ; VA=005CF6B2
c3_at 0xe6a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF6B5
c3_at 0xe6a5, 2, mov dword [ebx], eax ; VA=005CF6B7
c3_at 0xe6a7, 1, pop ebx ; VA=005CF6B9
c3_at 0xe6a8, 1, ret ; VA=005CF6BA
opaque 0xe6a9, 0x1ceabb, 0x1
c3_at 0xe6aa, 1, push ebp ; VA=005CF6BC
c3_at 0xe6ab, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF6BD
c3_at 0xe6ad, 2, push strict byte 0 ; VA=005CF6BF
c3_at 0xe6af, 2, push strict byte 0 ; VA=005CF6C1
c3_at 0xe6b1, 1, push ebx ; VA=005CF6C3
c3_at 0xe6b2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF6C4
c3_at 0xe6b4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF6C6
c3_at 0xe6b6, 1, push ebp ; VA=005CF6C8
c3_at 0xe6b7, 5, push strict dword 0x5cf71a ; VA=005CF6C9
c3_at 0xe6bc, 3, push dword fs:[eax] ; VA=005CF6CE
c3_at 0xe6bf, 3, mov dword fs:[eax], esp ; VA=005CF6D1
c3_at 0xe6c2, 4, cmp dword [byte ebx + 0x4c], strict byte 0 ; VA=005CF6D4
c3_at 0xe6c6, 2, jne short 0x5cf6ff ; VA=005CF6D8
c3_at 0xe6c8, 3, lea edx, [byte ebp - 4] ; VA=005CF6DA
c3_at 0xe6cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF6DD
c3_at 0xe6cd, 5, call near 0x5bf568 ; VA=005CF6DF
c3_at 0xe6d2, 3, mov eax, dword [byte ebp - 4] ; VA=005CF6E4
c3_at 0xe6d5, 1, push eax ; VA=005CF6E7
c3_at 0xe6d6, 3, lea edx, [byte ebp - 8] ; VA=005CF6E8
c3_at 0xe6d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF6EB
c3_at 0xe6db, 5, call near 0x5be1a8 ; VA=005CF6ED
c3_at 0xe6e0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF6F2
c3_at 0xe6e3, 3, lea edx, [byte ebx + 0x4c] ; VA=005CF6F5
c3_at 0xe6e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF6F8
c3_at 0xe6e8, 5, call near 0x5cf578 ; VA=005CF6FA
c3_at 0xe6ed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF6FF
c3_at 0xe6ef, 1, pop edx ; VA=005CF701
c3_at 0xe6f0, 1, pop ecx ; VA=005CF702
c3_at 0xe6f1, 1, pop ecx ; VA=005CF703
c3_at 0xe6f2, 3, mov dword fs:[eax], edx ; VA=005CF704
c3_at 0xe6f5, 5, push strict dword 0x5cf721 ; VA=005CF707
c3_at 0xe6fa, 3, lea eax, [byte ebp - 8] ; VA=005CF70C
c3_at 0xe6fd, 5, mov edx, strict dword 2 ; VA=005CF70F
c3_at 0xe702, 5, call near 0x405424 ; VA=005CF714
c3_at 0xe707, 1, ret ; VA=005CF719
c3_at 0xe708, 5, jmp near 0x404d1c ; VA=005CF71A
c3_at 0xe70d, 2, jmp short 0x5cf70c ; VA=005CF71F
c3_at 0xe70f, 1, pop ebx ; VA=005CF721
c3_at 0xe710, 1, pop ecx ; VA=005CF722
c3_at 0xe711, 1, pop ecx ; VA=005CF723
c3_at 0xe712, 1, pop ebp ; VA=005CF724
c3_at 0xe713, 1, ret ; VA=005CF725
    D7_linker_align 2
c3_at 0xe716, 3, lea edx, [byte eax + 0x4c] ; VA=005CF728
c3_at 0xe719, 5, call near 0x5cf6a4 ; VA=005CF72B
c3_at 0xe71e, 1, ret ; VA=005CF730
    D7_linker_align 3
c3_at 0xe722, 1, push ebp ; VA=005CF734
c3_at 0xe723, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF735
c3_at 0xe725, 2, push strict byte 0 ; VA=005CF737
c3_at 0xe727, 2, push strict byte 0 ; VA=005CF739
c3_at 0xe729, 1, push ebx ; VA=005CF73B
c3_at 0xe72a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF73C
c3_at 0xe72c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF73E
c3_at 0xe72e, 1, push ebp ; VA=005CF740
c3_at 0xe72f, 5, push strict dword 0x5cf792 ; VA=005CF741
c3_at 0xe734, 3, push dword fs:[eax] ; VA=005CF746
c3_at 0xe737, 3, mov dword fs:[eax], esp ; VA=005CF749
c3_at 0xe73a, 4, cmp dword [byte ebx + 0x50], strict byte 0 ; VA=005CF74C
c3_at 0xe73e, 2, jne short 0x5cf777 ; VA=005CF750
c3_at 0xe740, 3, lea edx, [byte ebp - 4] ; VA=005CF752
c3_at 0xe743, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF755
c3_at 0xe745, 5, call near 0x5bf7c4 ; VA=005CF757
c3_at 0xe74a, 3, mov eax, dword [byte ebp - 4] ; VA=005CF75C
c3_at 0xe74d, 1, push eax ; VA=005CF75F
c3_at 0xe74e, 3, lea edx, [byte ebp - 8] ; VA=005CF760
c3_at 0xe751, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF763
c3_at 0xe753, 5, call near 0x5be288 ; VA=005CF765
c3_at 0xe758, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF76A
c3_at 0xe75b, 3, lea edx, [byte ebx + 0x50] ; VA=005CF76D
c3_at 0xe75e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF770
c3_at 0xe760, 5, call near 0x5cf578 ; VA=005CF772
c3_at 0xe765, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF777
c3_at 0xe767, 1, pop edx ; VA=005CF779
c3_at 0xe768, 1, pop ecx ; VA=005CF77A
c3_at 0xe769, 1, pop ecx ; VA=005CF77B
c3_at 0xe76a, 3, mov dword fs:[eax], edx ; VA=005CF77C
c3_at 0xe76d, 5, push strict dword 0x5cf799 ; VA=005CF77F
c3_at 0xe772, 3, lea eax, [byte ebp - 8] ; VA=005CF784
c3_at 0xe775, 5, mov edx, strict dword 2 ; VA=005CF787
c3_at 0xe77a, 5, call near 0x405424 ; VA=005CF78C
c3_at 0xe77f, 1, ret ; VA=005CF791
c3_at 0xe780, 5, jmp near 0x404d1c ; VA=005CF792
c3_at 0xe785, 2, jmp short 0x5cf784 ; VA=005CF797
c3_at 0xe787, 1, pop ebx ; VA=005CF799
c3_at 0xe788, 1, pop ecx ; VA=005CF79A
c3_at 0xe789, 1, pop ecx ; VA=005CF79B
c3_at 0xe78a, 1, pop ebp ; VA=005CF79C
c3_at 0xe78b, 1, ret ; VA=005CF79D
    D7_linker_align 2
c3_at 0xe78e, 3, lea edx, [byte eax + 0x50] ; VA=005CF7A0
c3_at 0xe791, 5, call near 0x5cf6a4 ; VA=005CF7A3
c3_at 0xe796, 1, ret ; VA=005CF7A8
    D7_linker_align 3
c3_at 0xe79a, 1, push ebp ; VA=005CF7AC
c3_at 0xe79b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF7AD
c3_at 0xe79d, 2, push strict byte 0 ; VA=005CF7AF
c3_at 0xe79f, 2, push strict byte 0 ; VA=005CF7B1
c3_at 0xe7a1, 1, push ebx ; VA=005CF7B3
c3_at 0xe7a2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF7B4
c3_at 0xe7a4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF7B6
c3_at 0xe7a6, 1, push ebp ; VA=005CF7B8
c3_at 0xe7a7, 5, push strict dword 0x5cf80a ; VA=005CF7B9
c3_at 0xe7ac, 3, push dword fs:[eax] ; VA=005CF7BE
c3_at 0xe7af, 3, mov dword fs:[eax], esp ; VA=005CF7C1
c3_at 0xe7b2, 4, cmp dword [byte ebx + 0x54], strict byte 0 ; VA=005CF7C4
c3_at 0xe7b6, 2, jne short 0x5cf7ef ; VA=005CF7C8
c3_at 0xe7b8, 3, lea edx, [byte ebp - 4] ; VA=005CF7CA
c3_at 0xe7bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF7CD
c3_at 0xe7bd, 5, call near 0x5bfe34 ; VA=005CF7CF
c3_at 0xe7c2, 3, mov eax, dword [byte ebp - 4] ; VA=005CF7D4
c3_at 0xe7c5, 1, push eax ; VA=005CF7D7
c3_at 0xe7c6, 3, lea edx, [byte ebp - 8] ; VA=005CF7D8
c3_at 0xe7c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF7DB
c3_at 0xe7cb, 5, call near 0x5be368 ; VA=005CF7DD
c3_at 0xe7d0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF7E2
c3_at 0xe7d3, 3, lea edx, [byte ebx + 0x54] ; VA=005CF7E5
c3_at 0xe7d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF7E8
c3_at 0xe7d8, 5, call near 0x5cf578 ; VA=005CF7EA
c3_at 0xe7dd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF7EF
c3_at 0xe7df, 1, pop edx ; VA=005CF7F1
c3_at 0xe7e0, 1, pop ecx ; VA=005CF7F2
c3_at 0xe7e1, 1, pop ecx ; VA=005CF7F3
c3_at 0xe7e2, 3, mov dword fs:[eax], edx ; VA=005CF7F4
c3_at 0xe7e5, 5, push strict dword 0x5cf811 ; VA=005CF7F7
c3_at 0xe7ea, 3, lea eax, [byte ebp - 8] ; VA=005CF7FC
c3_at 0xe7ed, 5, mov edx, strict dword 2 ; VA=005CF7FF
c3_at 0xe7f2, 5, call near 0x405424 ; VA=005CF804
c3_at 0xe7f7, 1, ret ; VA=005CF809
c3_at 0xe7f8, 5, jmp near 0x404d1c ; VA=005CF80A
c3_at 0xe7fd, 2, jmp short 0x5cf7fc ; VA=005CF80F
c3_at 0xe7ff, 1, pop ebx ; VA=005CF811
c3_at 0xe800, 1, pop ecx ; VA=005CF812
c3_at 0xe801, 1, pop ecx ; VA=005CF813
c3_at 0xe802, 1, pop ebp ; VA=005CF814
c3_at 0xe803, 1, ret ; VA=005CF815
    D7_linker_align 2
c3_at 0xe806, 3, lea edx, [byte eax + 0x54] ; VA=005CF818
c3_at 0xe809, 5, call near 0x5cf6a4 ; VA=005CF81B
c3_at 0xe80e, 1, ret ; VA=005CF820
    D7_linker_align 3
c3_at 0xe812, 1, push ebp ; VA=005CF824
c3_at 0xe813, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF825
c3_at 0xe815, 2, push strict byte 0 ; VA=005CF827
c3_at 0xe817, 2, push strict byte 0 ; VA=005CF829
c3_at 0xe819, 1, push ebx ; VA=005CF82B
c3_at 0xe81a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF82C
c3_at 0xe81c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF82E
c3_at 0xe81e, 1, push ebp ; VA=005CF830
c3_at 0xe81f, 5, push strict dword 0x5cf882 ; VA=005CF831
c3_at 0xe824, 3, push dword fs:[eax] ; VA=005CF836
c3_at 0xe827, 3, mov dword fs:[eax], esp ; VA=005CF839
c3_at 0xe82a, 4, cmp dword [byte ebx + 0x58], strict byte 0 ; VA=005CF83C
c3_at 0xe82e, 2, jne short 0x5cf867 ; VA=005CF840
c3_at 0xe830, 3, lea edx, [byte ebp - 4] ; VA=005CF842
c3_at 0xe833, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF845
c3_at 0xe835, 5, call near 0x5c01fc ; VA=005CF847
c3_at 0xe83a, 3, mov eax, dword [byte ebp - 4] ; VA=005CF84C
c3_at 0xe83d, 1, push eax ; VA=005CF84F
c3_at 0xe83e, 3, lea edx, [byte ebp - 8] ; VA=005CF850
c3_at 0xe841, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF853
c3_at 0xe843, 5, call near 0x5be448 ; VA=005CF855
c3_at 0xe848, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF85A
c3_at 0xe84b, 3, lea edx, [byte ebx + 0x58] ; VA=005CF85D
c3_at 0xe84e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF860
c3_at 0xe850, 5, call near 0x5cf578 ; VA=005CF862
c3_at 0xe855, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF867
c3_at 0xe857, 1, pop edx ; VA=005CF869
c3_at 0xe858, 1, pop ecx ; VA=005CF86A
c3_at 0xe859, 1, pop ecx ; VA=005CF86B
c3_at 0xe85a, 3, mov dword fs:[eax], edx ; VA=005CF86C
c3_at 0xe85d, 5, push strict dword 0x5cf889 ; VA=005CF86F
c3_at 0xe862, 3, lea eax, [byte ebp - 8] ; VA=005CF874
c3_at 0xe865, 5, mov edx, strict dword 2 ; VA=005CF877
c3_at 0xe86a, 5, call near 0x405424 ; VA=005CF87C
c3_at 0xe86f, 1, ret ; VA=005CF881
c3_at 0xe870, 5, jmp near 0x404d1c ; VA=005CF882
c3_at 0xe875, 2, jmp short 0x5cf874 ; VA=005CF887
c3_at 0xe877, 1, pop ebx ; VA=005CF889
c3_at 0xe878, 1, pop ecx ; VA=005CF88A
c3_at 0xe879, 1, pop ecx ; VA=005CF88B
c3_at 0xe87a, 1, pop ebp ; VA=005CF88C
c3_at 0xe87b, 1, ret ; VA=005CF88D
    D7_linker_align 2
c3_at 0xe87e, 3, lea edx, [byte eax + 0x58] ; VA=005CF890
c3_at 0xe881, 5, call near 0x5cf6a4 ; VA=005CF893
c3_at 0xe886, 1, ret ; VA=005CF898
    D7_linker_align 3
c3_at 0xe88a, 1, push ebp ; VA=005CF89C
c3_at 0xe88b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF89D
c3_at 0xe88d, 2, push strict byte 0 ; VA=005CF89F
c3_at 0xe88f, 2, push strict byte 0 ; VA=005CF8A1
c3_at 0xe891, 1, push ebx ; VA=005CF8A3
c3_at 0xe892, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF8A4
c3_at 0xe894, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF8A6
c3_at 0xe896, 1, push ebp ; VA=005CF8A8
c3_at 0xe897, 5, push strict dword 0x5cf8fa ; VA=005CF8A9
c3_at 0xe89c, 3, push dword fs:[eax] ; VA=005CF8AE
c3_at 0xe89f, 3, mov dword fs:[eax], esp ; VA=005CF8B1
c3_at 0xe8a2, 4, cmp dword [byte ebx + 0x5c], strict byte 0 ; VA=005CF8B4
c3_at 0xe8a6, 2, jne short 0x5cf8df ; VA=005CF8B8
c3_at 0xe8a8, 3, lea edx, [byte ebp - 4] ; VA=005CF8BA
c3_at 0xe8ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF8BD
c3_at 0xe8ad, 5, call near 0x5c09d8 ; VA=005CF8BF
c3_at 0xe8b2, 3, mov eax, dword [byte ebp - 4] ; VA=005CF8C4
c3_at 0xe8b5, 1, push eax ; VA=005CF8C7
c3_at 0xe8b6, 3, lea edx, [byte ebp - 8] ; VA=005CF8C8
c3_at 0xe8b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF8CB
c3_at 0xe8bb, 5, call near 0x5be528 ; VA=005CF8CD
c3_at 0xe8c0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF8D2
c3_at 0xe8c3, 3, lea edx, [byte ebx + 0x5c] ; VA=005CF8D5
c3_at 0xe8c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF8D8
c3_at 0xe8c8, 5, call near 0x5cf578 ; VA=005CF8DA
c3_at 0xe8cd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF8DF
c3_at 0xe8cf, 1, pop edx ; VA=005CF8E1
c3_at 0xe8d0, 1, pop ecx ; VA=005CF8E2
c3_at 0xe8d1, 1, pop ecx ; VA=005CF8E3
c3_at 0xe8d2, 3, mov dword fs:[eax], edx ; VA=005CF8E4
c3_at 0xe8d5, 5, push strict dword 0x5cf901 ; VA=005CF8E7
c3_at 0xe8da, 3, lea eax, [byte ebp - 8] ; VA=005CF8EC
c3_at 0xe8dd, 5, mov edx, strict dword 2 ; VA=005CF8EF
c3_at 0xe8e2, 5, call near 0x405424 ; VA=005CF8F4
c3_at 0xe8e7, 1, ret ; VA=005CF8F9
c3_at 0xe8e8, 5, jmp near 0x404d1c ; VA=005CF8FA
c3_at 0xe8ed, 2, jmp short 0x5cf8ec ; VA=005CF8FF
c3_at 0xe8ef, 1, pop ebx ; VA=005CF901
c3_at 0xe8f0, 1, pop ecx ; VA=005CF902
c3_at 0xe8f1, 1, pop ecx ; VA=005CF903
c3_at 0xe8f2, 1, pop ebp ; VA=005CF904
c3_at 0xe8f3, 1, ret ; VA=005CF905
    D7_linker_align 2
c3_at 0xe8f6, 3, lea edx, [byte eax + 0x5c] ; VA=005CF908
c3_at 0xe8f9, 5, call near 0x5cf6a4 ; VA=005CF90B
c3_at 0xe8fe, 1, ret ; VA=005CF910
    D7_linker_align 3
c3_at 0xe902, 1, push ebp ; VA=005CF914
c3_at 0xe903, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF915
c3_at 0xe905, 2, push strict byte 0 ; VA=005CF917
c3_at 0xe907, 2, push strict byte 0 ; VA=005CF919
c3_at 0xe909, 1, push ebx ; VA=005CF91B
c3_at 0xe90a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF91C
c3_at 0xe90c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF91E
c3_at 0xe90e, 1, push ebp ; VA=005CF920
c3_at 0xe90f, 5, push strict dword 0x5cf972 ; VA=005CF921
c3_at 0xe914, 3, push dword fs:[eax] ; VA=005CF926
c3_at 0xe917, 3, mov dword fs:[eax], esp ; VA=005CF929
c3_at 0xe91a, 4, cmp dword [byte ebx + 0x60], strict byte 0 ; VA=005CF92C
c3_at 0xe91e, 2, jne short 0x5cf957 ; VA=005CF930
c3_at 0xe920, 3, lea edx, [byte ebp - 4] ; VA=005CF932
c3_at 0xe923, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF935
c3_at 0xe925, 5, call near 0x5c0dfc ; VA=005CF937
c3_at 0xe92a, 3, mov eax, dword [byte ebp - 4] ; VA=005CF93C
c3_at 0xe92d, 1, push eax ; VA=005CF93F
c3_at 0xe92e, 3, lea edx, [byte ebp - 8] ; VA=005CF940
c3_at 0xe931, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF943
c3_at 0xe933, 5, call near 0x5be62c ; VA=005CF945
c3_at 0xe938, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF94A
c3_at 0xe93b, 3, lea edx, [byte ebx + 0x60] ; VA=005CF94D
c3_at 0xe93e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF950
c3_at 0xe940, 5, call near 0x5cf578 ; VA=005CF952
c3_at 0xe945, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF957
c3_at 0xe947, 1, pop edx ; VA=005CF959
c3_at 0xe948, 1, pop ecx ; VA=005CF95A
c3_at 0xe949, 1, pop ecx ; VA=005CF95B
c3_at 0xe94a, 3, mov dword fs:[eax], edx ; VA=005CF95C
c3_at 0xe94d, 5, push strict dword 0x5cf979 ; VA=005CF95F
c3_at 0xe952, 3, lea eax, [byte ebp - 8] ; VA=005CF964
c3_at 0xe955, 5, mov edx, strict dword 2 ; VA=005CF967
c3_at 0xe95a, 5, call near 0x405424 ; VA=005CF96C
c3_at 0xe95f, 1, ret ; VA=005CF971
c3_at 0xe960, 5, jmp near 0x404d1c ; VA=005CF972
c3_at 0xe965, 2, jmp short 0x5cf964 ; VA=005CF977
c3_at 0xe967, 1, pop ebx ; VA=005CF979
c3_at 0xe968, 1, pop ecx ; VA=005CF97A
c3_at 0xe969, 1, pop ecx ; VA=005CF97B
c3_at 0xe96a, 1, pop ebp ; VA=005CF97C
c3_at 0xe96b, 1, ret ; VA=005CF97D
    D7_linker_align 2
c3_at 0xe96e, 3, lea edx, [byte eax + 0x60] ; VA=005CF980
c3_at 0xe971, 5, call near 0x5cf6a4 ; VA=005CF983
c3_at 0xe976, 1, ret ; VA=005CF988
    D7_linker_align 3
c3_at 0xe97a, 1, push ebp ; VA=005CF98C
c3_at 0xe97b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CF98D
c3_at 0xe97d, 2, push strict byte 0 ; VA=005CF98F
c3_at 0xe97f, 2, push strict byte 0 ; VA=005CF991
c3_at 0xe981, 1, push ebx ; VA=005CF993
c3_at 0xe982, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CF994
c3_at 0xe984, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF996
c3_at 0xe986, 1, push ebp ; VA=005CF998
c3_at 0xe987, 5, push strict dword 0x5cf9ea ; VA=005CF999
c3_at 0xe98c, 3, push dword fs:[eax] ; VA=005CF99E
c3_at 0xe98f, 3, mov dword fs:[eax], esp ; VA=005CF9A1
c3_at 0xe992, 4, cmp dword [byte ebx + 0x64], strict byte 0 ; VA=005CF9A4
c3_at 0xe996, 2, jne short 0x5cf9cf ; VA=005CF9A8
c3_at 0xe998, 3, lea edx, [byte ebp - 4] ; VA=005CF9AA
c3_at 0xe99b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF9AD
c3_at 0xe99d, 5, call near 0x5c1630 ; VA=005CF9AF
c3_at 0xe9a2, 3, mov eax, dword [byte ebp - 4] ; VA=005CF9B4
c3_at 0xe9a5, 1, push eax ; VA=005CF9B7
c3_at 0xe9a6, 3, lea edx, [byte ebp - 8] ; VA=005CF9B8
c3_at 0xe9a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF9BB
c3_at 0xe9ab, 5, call near 0x5be730 ; VA=005CF9BD
c3_at 0xe9b0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CF9C2
c3_at 0xe9b3, 3, lea edx, [byte ebx + 0x64] ; VA=005CF9C5
c3_at 0xe9b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CF9C8
c3_at 0xe9b8, 5, call near 0x5cf578 ; VA=005CF9CA
c3_at 0xe9bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CF9CF
c3_at 0xe9bf, 1, pop edx ; VA=005CF9D1
c3_at 0xe9c0, 1, pop ecx ; VA=005CF9D2
c3_at 0xe9c1, 1, pop ecx ; VA=005CF9D3
c3_at 0xe9c2, 3, mov dword fs:[eax], edx ; VA=005CF9D4
c3_at 0xe9c5, 5, push strict dword 0x5cf9f1 ; VA=005CF9D7
c3_at 0xe9ca, 3, lea eax, [byte ebp - 8] ; VA=005CF9DC
c3_at 0xe9cd, 5, mov edx, strict dword 2 ; VA=005CF9DF
c3_at 0xe9d2, 5, call near 0x405424 ; VA=005CF9E4
c3_at 0xe9d7, 1, ret ; VA=005CF9E9
c3_at 0xe9d8, 5, jmp near 0x404d1c ; VA=005CF9EA
c3_at 0xe9dd, 2, jmp short 0x5cf9dc ; VA=005CF9EF
c3_at 0xe9df, 1, pop ebx ; VA=005CF9F1
c3_at 0xe9e0, 1, pop ecx ; VA=005CF9F2
c3_at 0xe9e1, 1, pop ecx ; VA=005CF9F3
c3_at 0xe9e2, 1, pop ebp ; VA=005CF9F4
c3_at 0xe9e3, 1, ret ; VA=005CF9F5
    D7_linker_align 2
c3_at 0xe9e6, 3, lea edx, [byte eax + 0x64] ; VA=005CF9F8
c3_at 0xe9e9, 5, call near 0x5cf6a4 ; VA=005CF9FB
c3_at 0xe9ee, 1, ret ; VA=005CFA00
    D7_linker_align 3
c3_at 0xe9f2, 1, push ebp ; VA=005CFA04
c3_at 0xe9f3, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFA05
c3_at 0xe9f5, 2, push strict byte 0 ; VA=005CFA07
c3_at 0xe9f7, 2, push strict byte 0 ; VA=005CFA09
c3_at 0xe9f9, 1, push ebx ; VA=005CFA0B
c3_at 0xe9fa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFA0C
c3_at 0xe9fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFA0E
c3_at 0xe9fe, 1, push ebp ; VA=005CFA10
c3_at 0xe9ff, 5, push strict dword 0x5cfa62 ; VA=005CFA11
c3_at 0xea04, 3, push dword fs:[eax] ; VA=005CFA16
c3_at 0xea07, 3, mov dword fs:[eax], esp ; VA=005CFA19
c3_at 0xea0a, 4, cmp dword [byte ebx + 0x68], strict byte 0 ; VA=005CFA1C
c3_at 0xea0e, 2, jne short 0x5cfa47 ; VA=005CFA20
c3_at 0xea10, 3, lea edx, [byte ebp - 4] ; VA=005CFA22
c3_at 0xea13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFA25
c3_at 0xea15, 5, call near 0x5c1bbc ; VA=005CFA27
c3_at 0xea1a, 3, mov eax, dword [byte ebp - 4] ; VA=005CFA2C
c3_at 0xea1d, 1, push eax ; VA=005CFA2F
c3_at 0xea1e, 3, lea edx, [byte ebp - 8] ; VA=005CFA30
c3_at 0xea21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFA33
c3_at 0xea23, 5, call near 0x5be834 ; VA=005CFA35
c3_at 0xea28, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFA3A
c3_at 0xea2b, 3, lea edx, [byte ebx + 0x68] ; VA=005CFA3D
c3_at 0xea2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFA40
c3_at 0xea30, 5, call near 0x5cf578 ; VA=005CFA42
c3_at 0xea35, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFA47
c3_at 0xea37, 1, pop edx ; VA=005CFA49
c3_at 0xea38, 1, pop ecx ; VA=005CFA4A
c3_at 0xea39, 1, pop ecx ; VA=005CFA4B
c3_at 0xea3a, 3, mov dword fs:[eax], edx ; VA=005CFA4C
c3_at 0xea3d, 5, push strict dword 0x5cfa69 ; VA=005CFA4F
c3_at 0xea42, 3, lea eax, [byte ebp - 8] ; VA=005CFA54
c3_at 0xea45, 5, mov edx, strict dword 2 ; VA=005CFA57
c3_at 0xea4a, 5, call near 0x405424 ; VA=005CFA5C
c3_at 0xea4f, 1, ret ; VA=005CFA61
c3_at 0xea50, 5, jmp near 0x404d1c ; VA=005CFA62
c3_at 0xea55, 2, jmp short 0x5cfa54 ; VA=005CFA67
c3_at 0xea57, 1, pop ebx ; VA=005CFA69
c3_at 0xea58, 1, pop ecx ; VA=005CFA6A
c3_at 0xea59, 1, pop ecx ; VA=005CFA6B
c3_at 0xea5a, 1, pop ebp ; VA=005CFA6C
c3_at 0xea5b, 1, ret ; VA=005CFA6D
    D7_linker_align 2
c3_at 0xea5e, 3, lea edx, [byte eax + 0x68] ; VA=005CFA70
c3_at 0xea61, 5, call near 0x5cf6a4 ; VA=005CFA73
c3_at 0xea66, 1, ret ; VA=005CFA78
    D7_linker_align 3
c3_at 0xea6a, 1, push ebp ; VA=005CFA7C
c3_at 0xea6b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFA7D
c3_at 0xea6d, 2, push strict byte 0 ; VA=005CFA7F
c3_at 0xea6f, 2, push strict byte 0 ; VA=005CFA81
c3_at 0xea71, 1, push ebx ; VA=005CFA83
c3_at 0xea72, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFA84
c3_at 0xea74, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFA86
c3_at 0xea76, 1, push ebp ; VA=005CFA88
c3_at 0xea77, 5, push strict dword 0x5cfada ; VA=005CFA89
c3_at 0xea7c, 3, push dword fs:[eax] ; VA=005CFA8E
c3_at 0xea7f, 3, mov dword fs:[eax], esp ; VA=005CFA91
c3_at 0xea82, 4, cmp dword [byte ebx + 0x6c], strict byte 0 ; VA=005CFA94
c3_at 0xea86, 2, jne short 0x5cfabf ; VA=005CFA98
c3_at 0xea88, 3, lea edx, [byte ebp - 4] ; VA=005CFA9A
c3_at 0xea8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFA9D
c3_at 0xea8d, 5, call near 0x5c255c ; VA=005CFA9F
c3_at 0xea92, 3, mov eax, dword [byte ebp - 4] ; VA=005CFAA4
c3_at 0xea95, 1, push eax ; VA=005CFAA7
c3_at 0xea96, 3, lea edx, [byte ebp - 8] ; VA=005CFAA8
c3_at 0xea99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFAAB
c3_at 0xea9b, 5, call near 0x5be938 ; VA=005CFAAD
c3_at 0xeaa0, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFAB2
c3_at 0xeaa3, 3, lea edx, [byte ebx + 0x6c] ; VA=005CFAB5
c3_at 0xeaa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFAB8
c3_at 0xeaa8, 5, call near 0x5cf578 ; VA=005CFABA
c3_at 0xeaad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFABF
c3_at 0xeaaf, 1, pop edx ; VA=005CFAC1
c3_at 0xeab0, 1, pop ecx ; VA=005CFAC2
c3_at 0xeab1, 1, pop ecx ; VA=005CFAC3
c3_at 0xeab2, 3, mov dword fs:[eax], edx ; VA=005CFAC4
c3_at 0xeab5, 5, push strict dword 0x5cfae1 ; VA=005CFAC7
c3_at 0xeaba, 3, lea eax, [byte ebp - 8] ; VA=005CFACC
c3_at 0xeabd, 5, mov edx, strict dword 2 ; VA=005CFACF
c3_at 0xeac2, 5, call near 0x405424 ; VA=005CFAD4
c3_at 0xeac7, 1, ret ; VA=005CFAD9
c3_at 0xeac8, 5, jmp near 0x404d1c ; VA=005CFADA
c3_at 0xeacd, 2, jmp short 0x5cfacc ; VA=005CFADF
c3_at 0xeacf, 1, pop ebx ; VA=005CFAE1
c3_at 0xead0, 1, pop ecx ; VA=005CFAE2
c3_at 0xead1, 1, pop ecx ; VA=005CFAE3
c3_at 0xead2, 1, pop ebp ; VA=005CFAE4
c3_at 0xead3, 1, ret ; VA=005CFAE5
    D7_linker_align 2
c3_at 0xead6, 3, lea edx, [byte eax + 0x6c] ; VA=005CFAE8
c3_at 0xead9, 5, call near 0x5cf6a4 ; VA=005CFAEB
c3_at 0xeade, 1, ret ; VA=005CFAF0
    D7_linker_align 3
c3_at 0xeae2, 1, push ebp ; VA=005CFAF4
c3_at 0xeae3, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFAF5
c3_at 0xeae5, 2, push strict byte 0 ; VA=005CFAF7
c3_at 0xeae7, 2, push strict byte 0 ; VA=005CFAF9
c3_at 0xeae9, 1, push ebx ; VA=005CFAFB
c3_at 0xeaea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFAFC
c3_at 0xeaec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFAFE
c3_at 0xeaee, 1, push ebp ; VA=005CFB00
c3_at 0xeaef, 5, push strict dword 0x5cfb52 ; VA=005CFB01
c3_at 0xeaf4, 3, push dword fs:[eax] ; VA=005CFB06
c3_at 0xeaf7, 3, mov dword fs:[eax], esp ; VA=005CFB09
c3_at 0xeafa, 4, cmp dword [byte ebx + 0x70], strict byte 0 ; VA=005CFB0C
c3_at 0xeafe, 2, jne short 0x5cfb37 ; VA=005CFB10
c3_at 0xeb00, 3, lea edx, [byte ebp - 4] ; VA=005CFB12
c3_at 0xeb03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFB15
c3_at 0xeb05, 5, call near 0x5c30b8 ; VA=005CFB17
c3_at 0xeb0a, 3, mov eax, dword [byte ebp - 4] ; VA=005CFB1C
c3_at 0xeb0d, 1, push eax ; VA=005CFB1F
c3_at 0xeb0e, 3, lea edx, [byte ebp - 8] ; VA=005CFB20
c3_at 0xeb11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFB23
c3_at 0xeb13, 5, call near 0x5bea3c ; VA=005CFB25
c3_at 0xeb18, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFB2A
c3_at 0xeb1b, 3, lea edx, [byte ebx + 0x70] ; VA=005CFB2D
c3_at 0xeb1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFB30
c3_at 0xeb20, 5, call near 0x5cf578 ; VA=005CFB32
c3_at 0xeb25, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFB37
c3_at 0xeb27, 1, pop edx ; VA=005CFB39
c3_at 0xeb28, 1, pop ecx ; VA=005CFB3A
c3_at 0xeb29, 1, pop ecx ; VA=005CFB3B
c3_at 0xeb2a, 3, mov dword fs:[eax], edx ; VA=005CFB3C
c3_at 0xeb2d, 5, push strict dword 0x5cfb59 ; VA=005CFB3F
c3_at 0xeb32, 3, lea eax, [byte ebp - 8] ; VA=005CFB44
c3_at 0xeb35, 5, mov edx, strict dword 2 ; VA=005CFB47
c3_at 0xeb3a, 5, call near 0x405424 ; VA=005CFB4C
c3_at 0xeb3f, 1, ret ; VA=005CFB51
c3_at 0xeb40, 5, jmp near 0x404d1c ; VA=005CFB52
c3_at 0xeb45, 2, jmp short 0x5cfb44 ; VA=005CFB57
c3_at 0xeb47, 1, pop ebx ; VA=005CFB59
c3_at 0xeb48, 1, pop ecx ; VA=005CFB5A
c3_at 0xeb49, 1, pop ecx ; VA=005CFB5B
c3_at 0xeb4a, 1, pop ebp ; VA=005CFB5C
c3_at 0xeb4b, 1, ret ; VA=005CFB5D
    D7_linker_align 2
c3_at 0xeb4e, 3, lea edx, [byte eax + 0x70] ; VA=005CFB60
c3_at 0xeb51, 5, call near 0x5cf6a4 ; VA=005CFB63
c3_at 0xeb56, 1, ret ; VA=005CFB68
    D7_linker_align 3
c3_at 0xeb5a, 1, push ebp ; VA=005CFB6C
c3_at 0xeb5b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFB6D
c3_at 0xeb5d, 2, push strict byte 0 ; VA=005CFB6F
c3_at 0xeb5f, 2, push strict byte 0 ; VA=005CFB71
c3_at 0xeb61, 1, push ebx ; VA=005CFB73
c3_at 0xeb62, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFB74
c3_at 0xeb64, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFB76
c3_at 0xeb66, 1, push ebp ; VA=005CFB78
c3_at 0xeb67, 5, push strict dword 0x5cfbca ; VA=005CFB79
c3_at 0xeb6c, 3, push dword fs:[eax] ; VA=005CFB7E
c3_at 0xeb6f, 3, mov dword fs:[eax], esp ; VA=005CFB81
c3_at 0xeb72, 4, cmp dword [byte ebx + 0x74], strict byte 0 ; VA=005CFB84
c3_at 0xeb76, 2, jne short 0x5cfbaf ; VA=005CFB88
c3_at 0xeb78, 3, lea edx, [byte ebp - 4] ; VA=005CFB8A
c3_at 0xeb7b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFB8D
c3_at 0xeb7d, 5, call near 0x5c4028 ; VA=005CFB8F
c3_at 0xeb82, 3, mov eax, dword [byte ebp - 4] ; VA=005CFB94
c3_at 0xeb85, 1, push eax ; VA=005CFB97
c3_at 0xeb86, 3, lea edx, [byte ebp - 8] ; VA=005CFB98
c3_at 0xeb89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFB9B
c3_at 0xeb8b, 5, call near 0x5beb40 ; VA=005CFB9D
c3_at 0xeb90, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFBA2
c3_at 0xeb93, 3, lea edx, [byte ebx + 0x74] ; VA=005CFBA5
c3_at 0xeb96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFBA8
c3_at 0xeb98, 5, call near 0x5cf578 ; VA=005CFBAA
c3_at 0xeb9d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFBAF
c3_at 0xeb9f, 1, pop edx ; VA=005CFBB1
c3_at 0xeba0, 1, pop ecx ; VA=005CFBB2
c3_at 0xeba1, 1, pop ecx ; VA=005CFBB3
c3_at 0xeba2, 3, mov dword fs:[eax], edx ; VA=005CFBB4
c3_at 0xeba5, 5, push strict dword 0x5cfbd1 ; VA=005CFBB7
c3_at 0xebaa, 3, lea eax, [byte ebp - 8] ; VA=005CFBBC
c3_at 0xebad, 5, mov edx, strict dword 2 ; VA=005CFBBF
c3_at 0xebb2, 5, call near 0x405424 ; VA=005CFBC4
c3_at 0xebb7, 1, ret ; VA=005CFBC9
c3_at 0xebb8, 5, jmp near 0x404d1c ; VA=005CFBCA
c3_at 0xebbd, 2, jmp short 0x5cfbbc ; VA=005CFBCF
c3_at 0xebbf, 1, pop ebx ; VA=005CFBD1
c3_at 0xebc0, 1, pop ecx ; VA=005CFBD2
c3_at 0xebc1, 1, pop ecx ; VA=005CFBD3
c3_at 0xebc2, 1, pop ebp ; VA=005CFBD4
c3_at 0xebc3, 1, ret ; VA=005CFBD5
    D7_linker_align 2
c3_at 0xebc6, 3, lea edx, [byte eax + 0x74] ; VA=005CFBD8
c3_at 0xebc9, 5, call near 0x5cf6a4 ; VA=005CFBDB
c3_at 0xebce, 1, ret ; VA=005CFBE0
    D7_linker_align 3
c3_at 0xebd2, 1, push ebp ; VA=005CFBE4
c3_at 0xebd3, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFBE5
c3_at 0xebd5, 2, push strict byte 0 ; VA=005CFBE7
c3_at 0xebd7, 2, push strict byte 0 ; VA=005CFBE9
c3_at 0xebd9, 1, push ebx ; VA=005CFBEB
c3_at 0xebda, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFBEC
c3_at 0xebdc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFBEE
c3_at 0xebde, 1, push ebp ; VA=005CFBF0
c3_at 0xebdf, 5, push strict dword 0x5cfc42 ; VA=005CFBF1
c3_at 0xebe4, 3, push dword fs:[eax] ; VA=005CFBF6
c3_at 0xebe7, 3, mov dword fs:[eax], esp ; VA=005CFBF9
c3_at 0xebea, 4, cmp dword [byte ebx + 0x78], strict byte 0 ; VA=005CFBFC
c3_at 0xebee, 2, jne short 0x5cfc27 ; VA=005CFC00
c3_at 0xebf0, 3, lea edx, [byte ebp - 4] ; VA=005CFC02
c3_at 0xebf3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC05
c3_at 0xebf5, 5, call near 0x5c4cf0 ; VA=005CFC07
c3_at 0xebfa, 3, mov eax, dword [byte ebp - 4] ; VA=005CFC0C
c3_at 0xebfd, 1, push eax ; VA=005CFC0F
c3_at 0xebfe, 3, lea edx, [byte ebp - 8] ; VA=005CFC10
c3_at 0xec01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC13
c3_at 0xec03, 5, call near 0x5bec44 ; VA=005CFC15
c3_at 0xec08, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFC1A
c3_at 0xec0b, 3, lea edx, [byte ebx + 0x78] ; VA=005CFC1D
c3_at 0xec0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC20
c3_at 0xec10, 5, call near 0x5cf578 ; VA=005CFC22
c3_at 0xec15, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFC27
c3_at 0xec17, 1, pop edx ; VA=005CFC29
c3_at 0xec18, 1, pop ecx ; VA=005CFC2A
c3_at 0xec19, 1, pop ecx ; VA=005CFC2B
c3_at 0xec1a, 3, mov dword fs:[eax], edx ; VA=005CFC2C
c3_at 0xec1d, 5, push strict dword 0x5cfc49 ; VA=005CFC2F
c3_at 0xec22, 3, lea eax, [byte ebp - 8] ; VA=005CFC34
c3_at 0xec25, 5, mov edx, strict dword 2 ; VA=005CFC37
c3_at 0xec2a, 5, call near 0x405424 ; VA=005CFC3C
c3_at 0xec2f, 1, ret ; VA=005CFC41
c3_at 0xec30, 5, jmp near 0x404d1c ; VA=005CFC42
c3_at 0xec35, 2, jmp short 0x5cfc34 ; VA=005CFC47
c3_at 0xec37, 1, pop ebx ; VA=005CFC49
c3_at 0xec38, 1, pop ecx ; VA=005CFC4A
c3_at 0xec39, 1, pop ecx ; VA=005CFC4B
c3_at 0xec3a, 1, pop ebp ; VA=005CFC4C
c3_at 0xec3b, 1, ret ; VA=005CFC4D
    D7_linker_align 2
c3_at 0xec3e, 3, lea edx, [byte eax + 0x78] ; VA=005CFC50
c3_at 0xec41, 5, call near 0x5cf6a4 ; VA=005CFC53
c3_at 0xec46, 1, ret ; VA=005CFC58
    D7_linker_align 3
c3_at 0xec4a, 1, push ebp ; VA=005CFC5C
c3_at 0xec4b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFC5D
c3_at 0xec4d, 2, push strict byte 0 ; VA=005CFC5F
c3_at 0xec4f, 2, push strict byte 0 ; VA=005CFC61
c3_at 0xec51, 1, push ebx ; VA=005CFC63
c3_at 0xec52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFC64
c3_at 0xec54, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFC66
c3_at 0xec56, 1, push ebp ; VA=005CFC68
c3_at 0xec57, 5, push strict dword 0x5cfcba ; VA=005CFC69
c3_at 0xec5c, 3, push dword fs:[eax] ; VA=005CFC6E
c3_at 0xec5f, 3, mov dword fs:[eax], esp ; VA=005CFC71
c3_at 0xec62, 4, cmp dword [byte ebx + 0x7c], strict byte 0 ; VA=005CFC74
c3_at 0xec66, 2, jne short 0x5cfc9f ; VA=005CFC78
c3_at 0xec68, 3, lea edx, [byte ebp - 4] ; VA=005CFC7A
c3_at 0xec6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC7D
c3_at 0xec6d, 5, call near 0x5c5dcc ; VA=005CFC7F
c3_at 0xec72, 3, mov eax, dword [byte ebp - 4] ; VA=005CFC84
c3_at 0xec75, 1, push eax ; VA=005CFC87
c3_at 0xec76, 3, lea edx, [byte ebp - 8] ; VA=005CFC88
c3_at 0xec79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC8B
c3_at 0xec7b, 5, call near 0x5bed48 ; VA=005CFC8D
c3_at 0xec80, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFC92
c3_at 0xec83, 3, lea edx, [byte ebx + 0x7c] ; VA=005CFC95
c3_at 0xec86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFC98
c3_at 0xec88, 5, call near 0x5cf578 ; VA=005CFC9A
c3_at 0xec8d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFC9F
c3_at 0xec8f, 1, pop edx ; VA=005CFCA1
c3_at 0xec90, 1, pop ecx ; VA=005CFCA2
c3_at 0xec91, 1, pop ecx ; VA=005CFCA3
c3_at 0xec92, 3, mov dword fs:[eax], edx ; VA=005CFCA4
c3_at 0xec95, 5, push strict dword 0x5cfcc1 ; VA=005CFCA7
c3_at 0xec9a, 3, lea eax, [byte ebp - 8] ; VA=005CFCAC
c3_at 0xec9d, 5, mov edx, strict dword 2 ; VA=005CFCAF
c3_at 0xeca2, 5, call near 0x405424 ; VA=005CFCB4
c3_at 0xeca7, 1, ret ; VA=005CFCB9
c3_at 0xeca8, 5, jmp near 0x404d1c ; VA=005CFCBA
c3_at 0xecad, 2, jmp short 0x5cfcac ; VA=005CFCBF
c3_at 0xecaf, 1, pop ebx ; VA=005CFCC1
c3_at 0xecb0, 1, pop ecx ; VA=005CFCC2
c3_at 0xecb1, 1, pop ecx ; VA=005CFCC3
c3_at 0xecb2, 1, pop ebp ; VA=005CFCC4
c3_at 0xecb3, 1, ret ; VA=005CFCC5
    D7_linker_align 2
c3_at 0xecb6, 3, lea edx, [byte eax + 0x7c] ; VA=005CFCC8
c3_at 0xecb9, 5, call near 0x5cf6a4 ; VA=005CFCCB
c3_at 0xecbe, 1, ret ; VA=005CFCD0
    D7_linker_align 3
c3_at 0xecc2, 1, push ebp ; VA=005CFCD4
c3_at 0xecc3, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFCD5
c3_at 0xecc5, 2, push strict byte 0 ; VA=005CFCD7
c3_at 0xecc7, 2, push strict byte 0 ; VA=005CFCD9
c3_at 0xecc9, 1, push ebx ; VA=005CFCDB
c3_at 0xecca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFCDC
c3_at 0xeccc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFCDE
c3_at 0xecce, 1, push ebp ; VA=005CFCE0
c3_at 0xeccf, 5, push strict dword 0x5cfd38 ; VA=005CFCE1
c3_at 0xecd4, 3, push dword fs:[eax] ; VA=005CFCE6
c3_at 0xecd7, 3, mov dword fs:[eax], esp ; VA=005CFCE9
c3_at 0xecda, 7, cmp dword [dword ebx + 0x80], strict byte 0 ; VA=005CFCEC
c3_at 0xece1, 2, jne short 0x5cfd1d ; VA=005CFCF3
c3_at 0xece3, 3, lea edx, [byte ebp - 4] ; VA=005CFCF5
c3_at 0xece6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFCF8
c3_at 0xece8, 5, call near 0x5c6a70 ; VA=005CFCFA
c3_at 0xeced, 3, mov eax, dword [byte ebp - 4] ; VA=005CFCFF
c3_at 0xecf0, 1, push eax ; VA=005CFD02
c3_at 0xecf1, 3, lea edx, [byte ebp - 8] ; VA=005CFD03
c3_at 0xecf4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFD06
c3_at 0xecf6, 5, call near 0x5bee4c ; VA=005CFD08
c3_at 0xecfb, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFD0D
c3_at 0xecfe, 6, lea edx, [dword ebx + 0x80] ; VA=005CFD10
c3_at 0xed04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFD16
c3_at 0xed06, 5, call near 0x5cf578 ; VA=005CFD18
c3_at 0xed0b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFD1D
c3_at 0xed0d, 1, pop edx ; VA=005CFD1F
c3_at 0xed0e, 1, pop ecx ; VA=005CFD20
c3_at 0xed0f, 1, pop ecx ; VA=005CFD21
c3_at 0xed10, 3, mov dword fs:[eax], edx ; VA=005CFD22
c3_at 0xed13, 5, push strict dword 0x5cfd3f ; VA=005CFD25
c3_at 0xed18, 3, lea eax, [byte ebp - 8] ; VA=005CFD2A
c3_at 0xed1b, 5, mov edx, strict dword 2 ; VA=005CFD2D
c3_at 0xed20, 5, call near 0x405424 ; VA=005CFD32
c3_at 0xed25, 1, ret ; VA=005CFD37
c3_at 0xed26, 5, jmp near 0x404d1c ; VA=005CFD38
c3_at 0xed2b, 2, jmp short 0x5cfd2a ; VA=005CFD3D
c3_at 0xed2d, 1, pop ebx ; VA=005CFD3F
c3_at 0xed2e, 1, pop ecx ; VA=005CFD40
c3_at 0xed2f, 1, pop ecx ; VA=005CFD41
c3_at 0xed30, 1, pop ebp ; VA=005CFD42
c3_at 0xed31, 1, ret ; VA=005CFD43
c3_at 0xed32, 6, lea edx, [dword eax + 0x80] ; VA=005CFD44
c3_at 0xed38, 5, call near 0x5cf6a4 ; VA=005CFD4A
c3_at 0xed3d, 1, ret ; VA=005CFD4F
c3_at 0xed3e, 1, push ebp ; VA=005CFD50
c3_at 0xed3f, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFD51
c3_at 0xed41, 2, push strict byte 0 ; VA=005CFD53
c3_at 0xed43, 2, push strict byte 0 ; VA=005CFD55
c3_at 0xed45, 1, push ebx ; VA=005CFD57
c3_at 0xed46, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFD58
c3_at 0xed48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFD5A
c3_at 0xed4a, 1, push ebp ; VA=005CFD5C
c3_at 0xed4b, 5, push strict dword 0x5cfdb4 ; VA=005CFD5D
c3_at 0xed50, 3, push dword fs:[eax] ; VA=005CFD62
c3_at 0xed53, 3, mov dword fs:[eax], esp ; VA=005CFD65
c3_at 0xed56, 7, cmp dword [dword ebx + 0x84], strict byte 0 ; VA=005CFD68
c3_at 0xed5d, 2, jne short 0x5cfd99 ; VA=005CFD6F
c3_at 0xed5f, 3, lea edx, [byte ebp - 4] ; VA=005CFD71
c3_at 0xed62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFD74
c3_at 0xed64, 5, call near 0x5c7b28 ; VA=005CFD76
c3_at 0xed69, 3, mov eax, dword [byte ebp - 4] ; VA=005CFD7B
c3_at 0xed6c, 1, push eax ; VA=005CFD7E
c3_at 0xed6d, 3, lea edx, [byte ebp - 8] ; VA=005CFD7F
c3_at 0xed70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFD82
c3_at 0xed72, 5, call near 0x5bef50 ; VA=005CFD84
c3_at 0xed77, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFD89
c3_at 0xed7a, 6, lea edx, [dword ebx + 0x84] ; VA=005CFD8C
c3_at 0xed80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFD92
c3_at 0xed82, 5, call near 0x5cf578 ; VA=005CFD94
c3_at 0xed87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFD99
c3_at 0xed89, 1, pop edx ; VA=005CFD9B
c3_at 0xed8a, 1, pop ecx ; VA=005CFD9C
c3_at 0xed8b, 1, pop ecx ; VA=005CFD9D
c3_at 0xed8c, 3, mov dword fs:[eax], edx ; VA=005CFD9E
c3_at 0xed8f, 5, push strict dword 0x5cfdbb ; VA=005CFDA1
c3_at 0xed94, 3, lea eax, [byte ebp - 8] ; VA=005CFDA6
c3_at 0xed97, 5, mov edx, strict dword 2 ; VA=005CFDA9
c3_at 0xed9c, 5, call near 0x405424 ; VA=005CFDAE
c3_at 0xeda1, 1, ret ; VA=005CFDB3
c3_at 0xeda2, 5, jmp near 0x404d1c ; VA=005CFDB4
c3_at 0xeda7, 2, jmp short 0x5cfda6 ; VA=005CFDB9
c3_at 0xeda9, 1, pop ebx ; VA=005CFDBB
c3_at 0xedaa, 1, pop ecx ; VA=005CFDBC
c3_at 0xedab, 1, pop ecx ; VA=005CFDBD
c3_at 0xedac, 1, pop ebp ; VA=005CFDBE
c3_at 0xedad, 1, ret ; VA=005CFDBF
c3_at 0xedae, 6, lea edx, [dword eax + 0x84] ; VA=005CFDC0
c3_at 0xedb4, 5, call near 0x5cf6a4 ; VA=005CFDC6
c3_at 0xedb9, 1, ret ; VA=005CFDCB
c3_at 0xedba, 1, push ebp ; VA=005CFDCC
c3_at 0xedbb, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFDCD
c3_at 0xedbd, 2, push strict byte 0 ; VA=005CFDCF
c3_at 0xedbf, 2, push strict byte 0 ; VA=005CFDD1
c3_at 0xedc1, 1, push ebx ; VA=005CFDD3
c3_at 0xedc2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFDD4
c3_at 0xedc4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFDD6
c3_at 0xedc6, 1, push ebp ; VA=005CFDD8
c3_at 0xedc7, 5, push strict dword 0x5cfe30 ; VA=005CFDD9
c3_at 0xedcc, 3, push dword fs:[eax] ; VA=005CFDDE
c3_at 0xedcf, 3, mov dword fs:[eax], esp ; VA=005CFDE1
c3_at 0xedd2, 7, cmp dword [dword ebx + 0x88], strict byte 0 ; VA=005CFDE4
c3_at 0xedd9, 2, jne short 0x5cfe15 ; VA=005CFDEB
c3_at 0xeddb, 3, lea edx, [byte ebp - 4] ; VA=005CFDED
c3_at 0xedde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFDF0
c3_at 0xede0, 5, call near 0x5c8938 ; VA=005CFDF2
c3_at 0xede5, 3, mov eax, dword [byte ebp - 4] ; VA=005CFDF7
c3_at 0xede8, 1, push eax ; VA=005CFDFA
c3_at 0xede9, 3, lea edx, [byte ebp - 8] ; VA=005CFDFB
c3_at 0xedec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFDFE
c3_at 0xedee, 5, call near 0x5bf054 ; VA=005CFE00
c3_at 0xedf3, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFE05
c3_at 0xedf6, 6, lea edx, [dword ebx + 0x88] ; VA=005CFE08
c3_at 0xedfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFE0E
c3_at 0xedfe, 5, call near 0x5cf578 ; VA=005CFE10
c3_at 0xee03, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFE15
c3_at 0xee05, 1, pop edx ; VA=005CFE17
c3_at 0xee06, 1, pop ecx ; VA=005CFE18
c3_at 0xee07, 1, pop ecx ; VA=005CFE19
c3_at 0xee08, 3, mov dword fs:[eax], edx ; VA=005CFE1A
c3_at 0xee0b, 5, push strict dword 0x5cfe37 ; VA=005CFE1D
c3_at 0xee10, 3, lea eax, [byte ebp - 8] ; VA=005CFE22
c3_at 0xee13, 5, mov edx, strict dword 2 ; VA=005CFE25
c3_at 0xee18, 5, call near 0x405424 ; VA=005CFE2A
c3_at 0xee1d, 1, ret ; VA=005CFE2F
c3_at 0xee1e, 5, jmp near 0x404d1c ; VA=005CFE30
c3_at 0xee23, 2, jmp short 0x5cfe22 ; VA=005CFE35
c3_at 0xee25, 1, pop ebx ; VA=005CFE37
c3_at 0xee26, 1, pop ecx ; VA=005CFE38
c3_at 0xee27, 1, pop ecx ; VA=005CFE39
c3_at 0xee28, 1, pop ebp ; VA=005CFE3A
c3_at 0xee29, 1, ret ; VA=005CFE3B
c3_at 0xee2a, 6, lea edx, [dword eax + 0x88] ; VA=005CFE3C
c3_at 0xee30, 5, call near 0x5cf6a4 ; VA=005CFE42
c3_at 0xee35, 1, ret ; VA=005CFE47
c3_at 0xee36, 1, push ebp ; VA=005CFE48
c3_at 0xee37, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFE49
c3_at 0xee39, 2, push strict byte 0 ; VA=005CFE4B
c3_at 0xee3b, 2, push strict byte 0 ; VA=005CFE4D
c3_at 0xee3d, 1, push ebx ; VA=005CFE4F
c3_at 0xee3e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFE50
c3_at 0xee40, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFE52
c3_at 0xee42, 1, push ebp ; VA=005CFE54
c3_at 0xee43, 5, push strict dword 0x5cfeac ; VA=005CFE55
c3_at 0xee48, 3, push dword fs:[eax] ; VA=005CFE5A
c3_at 0xee4b, 3, mov dword fs:[eax], esp ; VA=005CFE5D
c3_at 0xee4e, 7, cmp dword [dword ebx + 0x8c], strict byte 0 ; VA=005CFE60
c3_at 0xee55, 2, jne short 0x5cfe91 ; VA=005CFE67
c3_at 0xee57, 3, lea edx, [byte ebp - 4] ; VA=005CFE69
c3_at 0xee5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFE6C
c3_at 0xee5c, 5, call near 0x5c9b5c ; VA=005CFE6E
c3_at 0xee61, 3, mov eax, dword [byte ebp - 4] ; VA=005CFE73
c3_at 0xee64, 1, push eax ; VA=005CFE76
c3_at 0xee65, 3, lea edx, [byte ebp - 8] ; VA=005CFE77
c3_at 0xee68, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFE7A
c3_at 0xee6a, 5, call near 0x5bf158 ; VA=005CFE7C
c3_at 0xee6f, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFE81
c3_at 0xee72, 6, lea edx, [dword ebx + 0x8c] ; VA=005CFE84
c3_at 0xee78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFE8A
c3_at 0xee7a, 5, call near 0x5cf578 ; VA=005CFE8C
c3_at 0xee7f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFE91
c3_at 0xee81, 1, pop edx ; VA=005CFE93
c3_at 0xee82, 1, pop ecx ; VA=005CFE94
c3_at 0xee83, 1, pop ecx ; VA=005CFE95
c3_at 0xee84, 3, mov dword fs:[eax], edx ; VA=005CFE96
c3_at 0xee87, 5, push strict dword 0x5cfeb3 ; VA=005CFE99
c3_at 0xee8c, 3, lea eax, [byte ebp - 8] ; VA=005CFE9E
c3_at 0xee8f, 5, mov edx, strict dword 2 ; VA=005CFEA1
c3_at 0xee94, 5, call near 0x405424 ; VA=005CFEA6
c3_at 0xee99, 1, ret ; VA=005CFEAB
c3_at 0xee9a, 5, jmp near 0x404d1c ; VA=005CFEAC
c3_at 0xee9f, 2, jmp short 0x5cfe9e ; VA=005CFEB1
c3_at 0xeea1, 1, pop ebx ; VA=005CFEB3
c3_at 0xeea2, 1, pop ecx ; VA=005CFEB4
c3_at 0xeea3, 1, pop ecx ; VA=005CFEB5
c3_at 0xeea4, 1, pop ebp ; VA=005CFEB6
c3_at 0xeea5, 1, ret ; VA=005CFEB7
c3_at 0xeea6, 6, lea edx, [dword eax + 0x8c] ; VA=005CFEB8
c3_at 0xeeac, 5, call near 0x5cf6a4 ; VA=005CFEBE
c3_at 0xeeb1, 1, ret ; VA=005CFEC3
c3_at 0xeeb2, 1, push ebp ; VA=005CFEC4
c3_at 0xeeb3, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFEC5
c3_at 0xeeb5, 2, push strict byte 0 ; VA=005CFEC7
c3_at 0xeeb7, 2, push strict byte 0 ; VA=005CFEC9
c3_at 0xeeb9, 1, push ebx ; VA=005CFECB
c3_at 0xeeba, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFECC
c3_at 0xeebc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFECE
c3_at 0xeebe, 1, push ebp ; VA=005CFED0
c3_at 0xeebf, 5, push strict dword 0x5cff28 ; VA=005CFED1
c3_at 0xeec4, 3, push dword fs:[eax] ; VA=005CFED6
c3_at 0xeec7, 3, mov dword fs:[eax], esp ; VA=005CFED9
c3_at 0xeeca, 7, cmp dword [dword ebx + 0x90], strict byte 0 ; VA=005CFEDC
c3_at 0xeed1, 2, jne short 0x5cff0d ; VA=005CFEE3
c3_at 0xeed3, 3, lea edx, [byte ebp - 4] ; VA=005CFEE5
c3_at 0xeed6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFEE8
c3_at 0xeed8, 5, call near 0x5caf24 ; VA=005CFEEA
c3_at 0xeedd, 3, mov eax, dword [byte ebp - 4] ; VA=005CFEEF
c3_at 0xeee0, 1, push eax ; VA=005CFEF2
c3_at 0xeee1, 3, lea edx, [byte ebp - 8] ; VA=005CFEF3
c3_at 0xeee4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFEF6
c3_at 0xeee6, 5, call near 0x5bf25c ; VA=005CFEF8
c3_at 0xeeeb, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFEFD
c3_at 0xeeee, 6, lea edx, [dword ebx + 0x90] ; VA=005CFF00
c3_at 0xeef4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFF06
c3_at 0xeef6, 5, call near 0x5cf578 ; VA=005CFF08
c3_at 0xeefb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFF0D
c3_at 0xeefd, 1, pop edx ; VA=005CFF0F
c3_at 0xeefe, 1, pop ecx ; VA=005CFF10
c3_at 0xeeff, 1, pop ecx ; VA=005CFF11
c3_at 0xef00, 3, mov dword fs:[eax], edx ; VA=005CFF12
c3_at 0xef03, 5, push strict dword 0x5cff2f ; VA=005CFF15
c3_at 0xef08, 3, lea eax, [byte ebp - 8] ; VA=005CFF1A
c3_at 0xef0b, 5, mov edx, strict dword 2 ; VA=005CFF1D
c3_at 0xef10, 5, call near 0x405424 ; VA=005CFF22
c3_at 0xef15, 1, ret ; VA=005CFF27
c3_at 0xef16, 5, jmp near 0x404d1c ; VA=005CFF28
c3_at 0xef1b, 2, jmp short 0x5cff1a ; VA=005CFF2D
c3_at 0xef1d, 1, pop ebx ; VA=005CFF2F
c3_at 0xef1e, 1, pop ecx ; VA=005CFF30
c3_at 0xef1f, 1, pop ecx ; VA=005CFF31
c3_at 0xef20, 1, pop ebp ; VA=005CFF32
c3_at 0xef21, 1, ret ; VA=005CFF33
c3_at 0xef22, 6, lea edx, [dword eax + 0x90] ; VA=005CFF34
c3_at 0xef28, 5, call near 0x5cf6a4 ; VA=005CFF3A
c3_at 0xef2d, 1, ret ; VA=005CFF3F
c3_at 0xef2e, 1, push ebp ; VA=005CFF40
c3_at 0xef2f, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFF41
c3_at 0xef31, 2, push strict byte 0 ; VA=005CFF43
c3_at 0xef33, 2, push strict byte 0 ; VA=005CFF45
c3_at 0xef35, 1, push ebx ; VA=005CFF47
c3_at 0xef36, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFF48
c3_at 0xef38, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFF4A
c3_at 0xef3a, 1, push ebp ; VA=005CFF4C
c3_at 0xef3b, 5, push strict dword 0x5cffa4 ; VA=005CFF4D
c3_at 0xef40, 3, push dword fs:[eax] ; VA=005CFF52
c3_at 0xef43, 3, mov dword fs:[eax], esp ; VA=005CFF55
c3_at 0xef46, 7, cmp dword [dword ebx + 0x94], strict byte 0 ; VA=005CFF58
c3_at 0xef4d, 2, jne short 0x5cff89 ; VA=005CFF5F
c3_at 0xef4f, 3, lea edx, [byte ebp - 4] ; VA=005CFF61
c3_at 0xef52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFF64
c3_at 0xef54, 5, call near 0x5cc700 ; VA=005CFF66
c3_at 0xef59, 3, mov eax, dword [byte ebp - 4] ; VA=005CFF6B
c3_at 0xef5c, 1, push eax ; VA=005CFF6E
c3_at 0xef5d, 3, lea edx, [byte ebp - 8] ; VA=005CFF6F
c3_at 0xef60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFF72
c3_at 0xef62, 5, call near 0x5bf360 ; VA=005CFF74
c3_at 0xef67, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFF79
c3_at 0xef6a, 6, lea edx, [dword ebx + 0x94] ; VA=005CFF7C
c3_at 0xef70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFF82
c3_at 0xef72, 5, call near 0x5cf578 ; VA=005CFF84
c3_at 0xef77, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFF89
c3_at 0xef79, 1, pop edx ; VA=005CFF8B
c3_at 0xef7a, 1, pop ecx ; VA=005CFF8C
c3_at 0xef7b, 1, pop ecx ; VA=005CFF8D
c3_at 0xef7c, 3, mov dword fs:[eax], edx ; VA=005CFF8E
c3_at 0xef7f, 5, push strict dword 0x5cffab ; VA=005CFF91
c3_at 0xef84, 3, lea eax, [byte ebp - 8] ; VA=005CFF96
c3_at 0xef87, 5, mov edx, strict dword 2 ; VA=005CFF99
c3_at 0xef8c, 5, call near 0x405424 ; VA=005CFF9E
c3_at 0xef91, 1, ret ; VA=005CFFA3
c3_at 0xef92, 5, jmp near 0x404d1c ; VA=005CFFA4
c3_at 0xef97, 2, jmp short 0x5cff96 ; VA=005CFFA9
c3_at 0xef99, 1, pop ebx ; VA=005CFFAB
c3_at 0xef9a, 1, pop ecx ; VA=005CFFAC
c3_at 0xef9b, 1, pop ecx ; VA=005CFFAD
c3_at 0xef9c, 1, pop ebp ; VA=005CFFAE
c3_at 0xef9d, 1, ret ; VA=005CFFAF
c3_at 0xef9e, 6, lea edx, [dword eax + 0x94] ; VA=005CFFB0
c3_at 0xefa4, 5, call near 0x5cf6a4 ; VA=005CFFB6
c3_at 0xefa9, 1, ret ; VA=005CFFBB
c3_at 0xefaa, 1, push ebp ; VA=005CFFBC
c3_at 0xefab, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005CFFBD
c3_at 0xefad, 2, push strict byte 0 ; VA=005CFFBF
c3_at 0xefaf, 2, push strict byte 0 ; VA=005CFFC1
c3_at 0xefb1, 1, push ebx ; VA=005CFFC3
c3_at 0xefb2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005CFFC4
c3_at 0xefb4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005CFFC6
c3_at 0xefb6, 1, push ebp ; VA=005CFFC8
c3_at 0xefb7, 5, push strict dword 0x5d0020 ; VA=005CFFC9
c3_at 0xefbc, 3, push dword fs:[eax] ; VA=005CFFCE
c3_at 0xefbf, 3, mov dword fs:[eax], esp ; VA=005CFFD1
c3_at 0xefc2, 7, cmp dword [dword ebx + 0x98], strict byte 0 ; VA=005CFFD4
c3_at 0xefc9, 2, jne short 0x5d0005 ; VA=005CFFDB
c3_at 0xefcb, 3, lea edx, [byte ebp - 4] ; VA=005CFFDD
c3_at 0xefce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFFE0
c3_at 0xefd0, 5, call near 0x5cdc34 ; VA=005CFFE2
c3_at 0xefd5, 3, mov eax, dword [byte ebp - 4] ; VA=005CFFE7
c3_at 0xefd8, 1, push eax ; VA=005CFFEA
c3_at 0xefd9, 3, lea edx, [byte ebp - 8] ; VA=005CFFEB
c3_at 0xefdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFFEE
c3_at 0xefde, 5, call near 0x5bf464 ; VA=005CFFF0
c3_at 0xefe3, 3, mov ecx, dword [byte ebp - 8] ; VA=005CFFF5
c3_at 0xefe6, 6, lea edx, [dword ebx + 0x98] ; VA=005CFFF8
c3_at 0xefec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005CFFFE
c3_at 0xefee, 5, call near 0x5cf578 ; VA=005D0000
c3_at 0xeff3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D0005
c3_at 0xeff5, 1, pop edx ; VA=005D0007
c3_at 0xeff6, 1, pop ecx ; VA=005D0008
c3_at 0xeff7, 1, pop ecx ; VA=005D0009
c3_at 0xeff8, 3, mov dword fs:[eax], edx ; VA=005D000A
c3_at 0xeffb, 5, push strict dword 0x5d0027 ; VA=005D000D
c3_at 0xf000, 3, lea eax, [byte ebp - 8] ; VA=005D0012
c3_at 0xf003, 5, mov edx, strict dword 2 ; VA=005D0015
c3_at 0xf008, 5, call near 0x405424 ; VA=005D001A
c3_at 0xf00d, 1, ret ; VA=005D001F
c3_at 0xf00e, 5, jmp near 0x404d1c ; VA=005D0020
c3_at 0xf013, 2, jmp short 0x5d0012 ; VA=005D0025
c3_at 0xf015, 1, pop ebx ; VA=005D0027
c3_at 0xf016, 1, pop ecx ; VA=005D0028
c3_at 0xf017, 1, pop ecx ; VA=005D0029
c3_at 0xf018, 1, pop ebp ; VA=005D002A
c3_at 0xf019, 1, ret ; VA=005D002B
c3_at 0xf01a, 6, lea edx, [dword eax + 0x98] ; VA=005D002C
c3_at 0xf020, 5, call near 0x5cf6a4 ; VA=005D0032
c3_at 0xf025, 1, ret ; VA=005D0037
c3_at 0xf026, 1, push ebx ; VA=005D0038
c3_at 0xf027, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0039
c3_at 0xf029, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D003B
c3_at 0xf02b, 5, call near 0x5cf6bc ; VA=005D003D
c3_at 0xf030, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0042
c3_at 0xf032, 5, call near 0x5cf734 ; VA=005D0044
c3_at 0xf037, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0049
c3_at 0xf039, 5, call near 0x5cf7ac ; VA=005D004B
c3_at 0xf03e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0050
c3_at 0xf040, 5, call near 0x5cf824 ; VA=005D0052
c3_at 0xf045, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0057
c3_at 0xf047, 5, call near 0x5cf89c ; VA=005D0059
c3_at 0xf04c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D005E
c3_at 0xf04e, 5, call near 0x5cf914 ; VA=005D0060
c3_at 0xf053, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0065
c3_at 0xf055, 5, call near 0x5cf98c ; VA=005D0067
c3_at 0xf05a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D006C
c3_at 0xf05c, 5, call near 0x5cfa04 ; VA=005D006E
c3_at 0xf061, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0073
c3_at 0xf063, 5, call near 0x5cfa7c ; VA=005D0075
c3_at 0xf068, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D007A
c3_at 0xf06a, 5, call near 0x5cfaf4 ; VA=005D007C
c3_at 0xf06f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0081
c3_at 0xf071, 5, call near 0x5cfb6c ; VA=005D0083
c3_at 0xf076, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0088
c3_at 0xf078, 5, call near 0x5cfbe4 ; VA=005D008A
c3_at 0xf07d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D008F
c3_at 0xf07f, 5, call near 0x5cfc5c ; VA=005D0091
c3_at 0xf084, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0096
c3_at 0xf086, 5, call near 0x5cfcd4 ; VA=005D0098
c3_at 0xf08b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D009D
c3_at 0xf08d, 5, call near 0x5cfd50 ; VA=005D009F
c3_at 0xf092, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00A4
c3_at 0xf094, 5, call near 0x5cfdcc ; VA=005D00A6
c3_at 0xf099, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00AB
c3_at 0xf09b, 5, call near 0x5cfe48 ; VA=005D00AD
c3_at 0xf0a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00B2
c3_at 0xf0a2, 5, call near 0x5cfec4 ; VA=005D00B4
c3_at 0xf0a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00B9
c3_at 0xf0a9, 5, call near 0x5cff40 ; VA=005D00BB
c3_at 0xf0ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00C0
c3_at 0xf0b0, 5, call near 0x5cffbc ; VA=005D00C2
c3_at 0xf0b5, 1, pop ebx ; VA=005D00C7
c3_at 0xf0b6, 1, ret ; VA=005D00C8
    D7_linker_align 3
c3_at 0xf0ba, 1, push ebx ; VA=005D00CC
c3_at 0xf0bb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D00CD
c3_at 0xf0bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00CF
c3_at 0xf0bf, 5, call near 0x5cf728 ; VA=005D00D1
c3_at 0xf0c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00D6
c3_at 0xf0c6, 5, call near 0x5cf7a0 ; VA=005D00D8
c3_at 0xf0cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00DD
c3_at 0xf0cd, 5, call near 0x5cf818 ; VA=005D00DF
c3_at 0xf0d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00E4
c3_at 0xf0d4, 5, call near 0x5cf890 ; VA=005D00E6
c3_at 0xf0d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00EB
c3_at 0xf0db, 5, call near 0x5cf908 ; VA=005D00ED
c3_at 0xf0e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00F2
c3_at 0xf0e2, 5, call near 0x5cf980 ; VA=005D00F4
c3_at 0xf0e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D00F9
c3_at 0xf0e9, 5, call near 0x5cf9f8 ; VA=005D00FB
c3_at 0xf0ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0100
c3_at 0xf0f0, 5, call near 0x5cfa70 ; VA=005D0102
c3_at 0xf0f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0107
c3_at 0xf0f7, 5, call near 0x5cfae8 ; VA=005D0109
c3_at 0xf0fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D010E
c3_at 0xf0fe, 5, call near 0x5cfb60 ; VA=005D0110
c3_at 0xf103, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0115
c3_at 0xf105, 5, call near 0x5cfbd8 ; VA=005D0117
c3_at 0xf10a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D011C
c3_at 0xf10c, 5, call near 0x5cfc50 ; VA=005D011E
c3_at 0xf111, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0123
c3_at 0xf113, 5, call near 0x5cfcc8 ; VA=005D0125
c3_at 0xf118, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D012A
c3_at 0xf11a, 5, call near 0x5cfd44 ; VA=005D012C
c3_at 0xf11f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0131
c3_at 0xf121, 5, call near 0x5cfdc0 ; VA=005D0133
c3_at 0xf126, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0138
c3_at 0xf128, 5, call near 0x5cfe3c ; VA=005D013A
c3_at 0xf12d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D013F
c3_at 0xf12f, 5, call near 0x5cfeb8 ; VA=005D0141
c3_at 0xf134, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0146
c3_at 0xf136, 5, call near 0x5cff34 ; VA=005D0148
c3_at 0xf13b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D014D
c3_at 0xf13d, 5, call near 0x5cffb0 ; VA=005D014F
c3_at 0xf142, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0154
c3_at 0xf144, 5, call near 0x5d002c ; VA=005D0156
c3_at 0xf149, 1, pop ebx ; VA=005D015B
c3_at 0xf14a, 1, ret ; VA=005D015C
opaque 0xf14b, 0x1cf55d, 0x3
c3_at 0xf14e, 7, cmp byte [dword eax + 0x258], strict byte 1 ; VA=005D0160
c3_at 0xf155, 6, jne near 0x5d02db ; VA=005D0167
c3_at 0xf15b, 7, test byte [dword eax + 0x259], strict byte 4 ; VA=005D016D
c3_at 0xf162, 3, setne dl ; VA=005D0174
c3_at 0xf165, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D0177
c3_at 0xf167, 2, je short 0x5d01de ; VA=005D0179
c3_at 0xf169, 7, test byte [dword eax + 0x259], strict byte 8 ; VA=005D017B
c3_at 0xf170, 2, je short 0x5d01de ; VA=005D0182
c3_at 0xf172, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D0184
c3_at 0xf179, 3, setne dl ; VA=005D018B
c3_at 0xf17c, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D018E
c3_at 0xf17e, 2, je short 0x5d01a6 ; VA=005D0190
c3_at 0xf180, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D0192
c3_at 0xf187, 2, je short 0x5d01a6 ; VA=005D0199
c3_at 0xf189, 6, mov eax, dword [dword eax + 0x98] ; VA=005D019B
c3_at 0xf18f, 5, jmp near 0x5d031b ; VA=005D01A1
c3_at 0xf194, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D01A6
c3_at 0xf19b, 3, setne cl ; VA=005D01AD
c3_at 0xf19e, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D01B0
c3_at 0xf1a0, 2, je short 0x5d01bf ; VA=005D01B2
c3_at 0xf1a2, 6, mov eax, dword [dword eax + 0x90] ; VA=005D01B4
c3_at 0xf1a8, 5, jmp near 0x5d031b ; VA=005D01BA
c3_at 0xf1ad, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D01BF
c3_at 0xf1b4, 2, je short 0x5d01d3 ; VA=005D01C6
c3_at 0xf1b6, 6, mov eax, dword [dword eax + 0x94] ; VA=005D01C8
c3_at 0xf1bc, 5, jmp near 0x5d031b ; VA=005D01CE
c3_at 0xf1c1, 6, mov eax, dword [dword eax + 0x8c] ; VA=005D01D3
c3_at 0xf1c7, 5, jmp near 0x5d031b ; VA=005D01D9
c3_at 0xf1cc, 7, test byte [dword eax + 0x259], strict byte 4 ; VA=005D01DE
c3_at 0xf1d3, 3, setne cl ; VA=005D01E5
c3_at 0xf1d6, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D01E8
c3_at 0xf1d8, 2, je short 0x5d023a ; VA=005D01EA
c3_at 0xf1da, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D01EC
c3_at 0xf1e1, 3, setne dl ; VA=005D01F3
c3_at 0xf1e4, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D01F6
c3_at 0xf1e6, 2, je short 0x5d020b ; VA=005D01F8
c3_at 0xf1e8, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D01FA
c3_at 0xf1ef, 2, je short 0x5d020b ; VA=005D0201
c3_at 0xf1f1, 3, mov eax, dword [byte eax + 0x78] ; VA=005D0203
c3_at 0xf1f4, 5, jmp near 0x5d031b ; VA=005D0206
c3_at 0xf1f9, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D020B
c3_at 0xf200, 3, setne cl ; VA=005D0212
c3_at 0xf203, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D0215
c3_at 0xf205, 2, je short 0x5d0221 ; VA=005D0217
c3_at 0xf207, 3, mov eax, dword [byte eax + 0x70] ; VA=005D0219
c3_at 0xf20a, 5, jmp near 0x5d031b ; VA=005D021C
c3_at 0xf20f, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D0221
c3_at 0xf216, 2, je short 0x5d0232 ; VA=005D0228
c3_at 0xf218, 3, mov eax, dword [byte eax + 0x74] ; VA=005D022A
c3_at 0xf21b, 5, jmp near 0x5d031b ; VA=005D022D
c3_at 0xf220, 3, mov eax, dword [byte eax + 0x6c] ; VA=005D0232
c3_at 0xf223, 5, jmp near 0x5d031b ; VA=005D0235
c3_at 0xf228, 7, test byte [dword eax + 0x259], strict byte 8 ; VA=005D023A
c3_at 0xf22f, 2, je short 0x5d029a ; VA=005D0241
c3_at 0xf231, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D0243
c3_at 0xf238, 3, setne dl ; VA=005D024A
c3_at 0xf23b, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D024D
c3_at 0xf23d, 2, je short 0x5d0265 ; VA=005D024F
c3_at 0xf23f, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D0251
c3_at 0xf246, 2, je short 0x5d0265 ; VA=005D0258
c3_at 0xf248, 6, mov eax, dword [dword eax + 0x88] ; VA=005D025A
c3_at 0xf24e, 5, jmp near 0x5d031b ; VA=005D0260
c3_at 0xf253, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D0265
c3_at 0xf25a, 3, setne cl ; VA=005D026C
c3_at 0xf25d, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D026F
c3_at 0xf25f, 2, je short 0x5d027e ; VA=005D0271
c3_at 0xf261, 6, mov eax, dword [dword eax + 0x80] ; VA=005D0273
c3_at 0xf267, 5, jmp near 0x5d031b ; VA=005D0279
c3_at 0xf26c, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D027E
c3_at 0xf273, 2, je short 0x5d0292 ; VA=005D0285
c3_at 0xf275, 6, mov eax, dword [dword eax + 0x84] ; VA=005D0287
c3_at 0xf27b, 5, jmp near 0x5d031b ; VA=005D028D
c3_at 0xf280, 3, mov eax, dword [byte eax + 0x7c] ; VA=005D0292
c3_at 0xf283, 5, jmp near 0x5d031b ; VA=005D0295
c3_at 0xf288, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D029A
c3_at 0xf28f, 3, setne dl ; VA=005D02A1
c3_at 0xf292, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D02A4
c3_at 0xf294, 2, je short 0x5d02b6 ; VA=005D02A6
c3_at 0xf296, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D02A8
c3_at 0xf29d, 2, je short 0x5d02b6 ; VA=005D02AF
c3_at 0xf29f, 3, mov eax, dword [byte eax + 0x68] ; VA=005D02B1
c3_at 0xf2a2, 2, jmp short 0x5d031b ; VA=005D02B4
c3_at 0xf2a4, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D02B6
c3_at 0xf2ab, 3, setne cl ; VA=005D02BD
c3_at 0xf2ae, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D02C0
c3_at 0xf2b0, 2, je short 0x5d02c9 ; VA=005D02C2
c3_at 0xf2b2, 3, mov eax, dword [byte eax + 0x60] ; VA=005D02C4
c3_at 0xf2b5, 2, jmp short 0x5d031b ; VA=005D02C7
c3_at 0xf2b7, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D02C9
c3_at 0xf2be, 2, je short 0x5d02d7 ; VA=005D02D0
c3_at 0xf2c0, 3, mov eax, dword [byte eax + 0x64] ; VA=005D02D2
c3_at 0xf2c3, 2, jmp short 0x5d031b ; VA=005D02D5
c3_at 0xf2c5, 3, mov eax, dword [byte eax + 0x5c] ; VA=005D02D7
c3_at 0xf2c8, 1, ret ; VA=005D02DA
c3_at 0xf2c9, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D02DB
c3_at 0xf2d0, 3, setne dl ; VA=005D02E2
c3_at 0xf2d3, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D02E5
c3_at 0xf2d5, 2, je short 0x5d02f7 ; VA=005D02E7
c3_at 0xf2d7, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D02E9
c3_at 0xf2de, 2, je short 0x5d02f7 ; VA=005D02F0
c3_at 0xf2e0, 3, mov eax, dword [byte eax + 0x58] ; VA=005D02F2
c3_at 0xf2e3, 2, jmp short 0x5d031b ; VA=005D02F5
c3_at 0xf2e5, 7, test byte [dword eax + 0x259], strict byte 1 ; VA=005D02F7
c3_at 0xf2ec, 3, setne cl ; VA=005D02FE
c3_at 0xf2ef, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D0301
c3_at 0xf2f1, 2, je short 0x5d030a ; VA=005D0303
c3_at 0xf2f3, 3, mov eax, dword [byte eax + 0x50] ; VA=005D0305
c3_at 0xf2f6, 2, jmp short 0x5d031b ; VA=005D0308
c3_at 0xf2f8, 7, test byte [dword eax + 0x259], strict byte 2 ; VA=005D030A
c3_at 0xf2ff, 2, je short 0x5d0318 ; VA=005D0311
c3_at 0xf301, 3, mov eax, dword [byte eax + 0x54] ; VA=005D0313
c3_at 0xf304, 2, jmp short 0x5d031b ; VA=005D0316
c3_at 0xf306, 3, mov eax, dword [byte eax + 0x4c] ; VA=005D0318
c3_at 0xf309, 1, ret ; VA=005D031B
c3_at 0xf30a, 1, push ebx ; VA=005D031C
c3_at 0xf30b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D031D
c3_at 0xf30d, 7, cmp byte [dword ebx + 0x258], strict byte 1 ; VA=005D031F
c3_at 0xf314, 6, jne near 0x5d0599 ; VA=005D0326
c3_at 0xf31a, 7, test byte [dword ebx + 0x259], strict byte 4 ; VA=005D032C
c3_at 0xf321, 3, setne al ; VA=005D0333
c3_at 0xf324, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0336
c3_at 0xf326, 6, je near 0x5d03e5 ; VA=005D0338
c3_at 0xf32c, 7, test byte [dword ebx + 0x259], strict byte 8 ; VA=005D033E
c3_at 0xf333, 6, je near 0x5d03e5 ; VA=005D0345
c3_at 0xf339, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D034B
c3_at 0xf340, 3, setne al ; VA=005D0352
c3_at 0xf343, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0355
c3_at 0xf345, 2, je short 0x5d037d ; VA=005D0357
c3_at 0xf347, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0359
c3_at 0xf34e, 2, je short 0x5d037d ; VA=005D0360
c3_at 0xf350, 7, cmp dword [dword ebx + 0x98], strict byte 0 ; VA=005D0362
c3_at 0xf357, 2, jne short 0x5d0372 ; VA=005D0369
c3_at 0xf359, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D036B
c3_at 0xf35b, 5, call near 0x5d0038 ; VA=005D036D
c3_at 0xf360, 6, mov eax, dword [dword ebx + 0x98] ; VA=005D0372
c3_at 0xf366, 5, jmp near 0x5d060d ; VA=005D0378
c3_at 0xf36b, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D037D
c3_at 0xf372, 3, setne dl ; VA=005D0384
c3_at 0xf375, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0387
c3_at 0xf377, 2, je short 0x5d03a6 ; VA=005D0389
c3_at 0xf379, 7, cmp dword [dword ebx + 0x90], strict byte 0 ; VA=005D038B
c3_at 0xf380, 2, jne short 0x5d039b ; VA=005D0392
c3_at 0xf382, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0394
c3_at 0xf384, 5, call near 0x5d0038 ; VA=005D0396
c3_at 0xf389, 6, mov eax, dword [dword ebx + 0x90] ; VA=005D039B
c3_at 0xf38f, 5, jmp near 0x5d060d ; VA=005D03A1
c3_at 0xf394, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D03A6
c3_at 0xf39b, 2, je short 0x5d03ca ; VA=005D03AD
c3_at 0xf39d, 7, cmp dword [dword ebx + 0x94], strict byte 0 ; VA=005D03AF
c3_at 0xf3a4, 2, jne short 0x5d03bf ; VA=005D03B6
c3_at 0xf3a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D03B8
c3_at 0xf3a8, 5, call near 0x5d0038 ; VA=005D03BA
c3_at 0xf3ad, 6, mov eax, dword [dword ebx + 0x94] ; VA=005D03BF
c3_at 0xf3b3, 5, jmp near 0x5d060d ; VA=005D03C5
c3_at 0xf3b8, 7, cmp dword [dword ebx + 0x8c], strict byte 0 ; VA=005D03CA
c3_at 0xf3bf, 2, jne short 0x5d03da ; VA=005D03D1
c3_at 0xf3c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D03D3
c3_at 0xf3c3, 5, call near 0x5d0038 ; VA=005D03D5
c3_at 0xf3c8, 6, mov eax, dword [dword ebx + 0x8c] ; VA=005D03DA
c3_at 0xf3ce, 5, jmp near 0x5d060d ; VA=005D03E0
c3_at 0xf3d3, 7, test byte [dword ebx + 0x259], strict byte 4 ; VA=005D03E5
c3_at 0xf3da, 3, setne dl ; VA=005D03EC
c3_at 0xf3dd, 2, c3rr 0x84, al, al ; test al, al ; VA=005D03EF
c3_at 0xf3df, 6, je near 0x5d0479 ; VA=005D03F1
c3_at 0xf3e5, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D03F7
c3_at 0xf3ec, 3, setne al ; VA=005D03FE
c3_at 0xf3ef, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0401
c3_at 0xf3f1, 2, je short 0x5d0423 ; VA=005D0403
c3_at 0xf3f3, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0405
c3_at 0xf3fa, 2, je short 0x5d0423 ; VA=005D040C
c3_at 0xf3fc, 4, cmp dword [byte ebx + 0x78], strict byte 0 ; VA=005D040E
c3_at 0xf400, 2, jne short 0x5d041b ; VA=005D0412
c3_at 0xf402, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0414
c3_at 0xf404, 5, call near 0x5d0038 ; VA=005D0416
c3_at 0xf409, 3, mov eax, dword [byte ebx + 0x78] ; VA=005D041B
c3_at 0xf40c, 5, jmp near 0x5d060d ; VA=005D041E
c3_at 0xf411, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D0423
c3_at 0xf418, 3, setne dl ; VA=005D042A
c3_at 0xf41b, 2, c3rr 0x84, al, al ; test al, al ; VA=005D042D
c3_at 0xf41d, 2, je short 0x5d0446 ; VA=005D042F
c3_at 0xf41f, 4, cmp dword [byte ebx + 0x70], strict byte 0 ; VA=005D0431
c3_at 0xf423, 2, jne short 0x5d043e ; VA=005D0435
c3_at 0xf425, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0437
c3_at 0xf427, 5, call near 0x5d0038 ; VA=005D0439
c3_at 0xf42c, 3, mov eax, dword [byte ebx + 0x70] ; VA=005D043E
c3_at 0xf42f, 5, jmp near 0x5d060d ; VA=005D0441
c3_at 0xf434, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0446
c3_at 0xf43b, 2, je short 0x5d0464 ; VA=005D044D
c3_at 0xf43d, 4, cmp dword [byte ebx + 0x74], strict byte 0 ; VA=005D044F
c3_at 0xf441, 2, jne short 0x5d045c ; VA=005D0453
c3_at 0xf443, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0455
c3_at 0xf445, 5, call near 0x5d0038 ; VA=005D0457
c3_at 0xf44a, 3, mov eax, dword [byte ebx + 0x74] ; VA=005D045C
c3_at 0xf44d, 5, jmp near 0x5d060d ; VA=005D045F
c3_at 0xf452, 4, cmp dword [byte ebx + 0x6c], strict byte 0 ; VA=005D0464
c3_at 0xf456, 2, jne short 0x5d0471 ; VA=005D0468
c3_at 0xf458, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D046A
c3_at 0xf45a, 5, call near 0x5d0038 ; VA=005D046C
c3_at 0xf45f, 3, mov eax, dword [byte ebx + 0x6c] ; VA=005D0471
c3_at 0xf462, 5, jmp near 0x5d060d ; VA=005D0474
c3_at 0xf467, 7, test byte [dword ebx + 0x259], strict byte 8 ; VA=005D0479
c3_at 0xf46e, 6, je near 0x5d051a ; VA=005D0480
c3_at 0xf474, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D0486
c3_at 0xf47b, 3, setne al ; VA=005D048D
c3_at 0xf47e, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0490
c3_at 0xf480, 2, je short 0x5d04b8 ; VA=005D0492
c3_at 0xf482, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0494
c3_at 0xf489, 2, je short 0x5d04b8 ; VA=005D049B
c3_at 0xf48b, 7, cmp dword [dword ebx + 0x88], strict byte 0 ; VA=005D049D
c3_at 0xf492, 2, jne short 0x5d04ad ; VA=005D04A4
c3_at 0xf494, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D04A6
c3_at 0xf496, 5, call near 0x5d0038 ; VA=005D04A8
c3_at 0xf49b, 6, mov eax, dword [dword ebx + 0x88] ; VA=005D04AD
c3_at 0xf4a1, 5, jmp near 0x5d060d ; VA=005D04B3
c3_at 0xf4a6, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D04B8
c3_at 0xf4ad, 3, setne dl ; VA=005D04BF
c3_at 0xf4b0, 2, c3rr 0x84, al, al ; test al, al ; VA=005D04C2
c3_at 0xf4b2, 2, je short 0x5d04e1 ; VA=005D04C4
c3_at 0xf4b4, 7, cmp dword [dword ebx + 0x80], strict byte 0 ; VA=005D04C6
c3_at 0xf4bb, 2, jne short 0x5d04d6 ; VA=005D04CD
c3_at 0xf4bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D04CF
c3_at 0xf4bf, 5, call near 0x5d0038 ; VA=005D04D1
c3_at 0xf4c4, 6, mov eax, dword [dword ebx + 0x80] ; VA=005D04D6
c3_at 0xf4ca, 5, jmp near 0x5d060d ; VA=005D04DC
c3_at 0xf4cf, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D04E1
c3_at 0xf4d6, 2, je short 0x5d0505 ; VA=005D04E8
c3_at 0xf4d8, 7, cmp dword [dword ebx + 0x84], strict byte 0 ; VA=005D04EA
c3_at 0xf4df, 2, jne short 0x5d04fa ; VA=005D04F1
c3_at 0xf4e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D04F3
c3_at 0xf4e3, 5, call near 0x5d0038 ; VA=005D04F5
c3_at 0xf4e8, 6, mov eax, dword [dword ebx + 0x84] ; VA=005D04FA
c3_at 0xf4ee, 5, jmp near 0x5d060d ; VA=005D0500
c3_at 0xf4f3, 4, cmp dword [byte ebx + 0x7c], strict byte 0 ; VA=005D0505
c3_at 0xf4f7, 2, jne short 0x5d0512 ; VA=005D0509
c3_at 0xf4f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D050B
c3_at 0xf4fb, 5, call near 0x5d0038 ; VA=005D050D
c3_at 0xf500, 3, mov eax, dword [byte ebx + 0x7c] ; VA=005D0512
c3_at 0xf503, 5, jmp near 0x5d060d ; VA=005D0515
c3_at 0xf508, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D051A
c3_at 0xf50f, 3, setne al ; VA=005D0521
c3_at 0xf512, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0524
c3_at 0xf514, 2, je short 0x5d0546 ; VA=005D0526
c3_at 0xf516, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0528
c3_at 0xf51d, 2, je short 0x5d0546 ; VA=005D052F
c3_at 0xf51f, 4, cmp dword [byte ebx + 0x68], strict byte 0 ; VA=005D0531
c3_at 0xf523, 2, jne short 0x5d053e ; VA=005D0535
c3_at 0xf525, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0537
c3_at 0xf527, 5, call near 0x5d0038 ; VA=005D0539
c3_at 0xf52c, 3, mov eax, dword [byte ebx + 0x68] ; VA=005D053E
c3_at 0xf52f, 5, jmp near 0x5d060d ; VA=005D0541
c3_at 0xf534, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D0546
c3_at 0xf53b, 3, setne dl ; VA=005D054D
c3_at 0xf53e, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0550
c3_at 0xf540, 2, je short 0x5d0569 ; VA=005D0552
c3_at 0xf542, 4, cmp dword [byte ebx + 0x60], strict byte 0 ; VA=005D0554
c3_at 0xf546, 2, jne short 0x5d0561 ; VA=005D0558
c3_at 0xf548, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D055A
c3_at 0xf54a, 5, call near 0x5d0038 ; VA=005D055C
c3_at 0xf54f, 3, mov eax, dword [byte ebx + 0x60] ; VA=005D0561
c3_at 0xf552, 5, jmp near 0x5d060d ; VA=005D0564
c3_at 0xf557, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D0569
c3_at 0xf55e, 2, je short 0x5d0587 ; VA=005D0570
c3_at 0xf560, 4, cmp dword [byte ebx + 0x64], strict byte 0 ; VA=005D0572
c3_at 0xf564, 2, jne short 0x5d057f ; VA=005D0576
c3_at 0xf566, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0578
c3_at 0xf568, 5, call near 0x5d0038 ; VA=005D057A
c3_at 0xf56d, 3, mov eax, dword [byte ebx + 0x64] ; VA=005D057F
c3_at 0xf570, 5, jmp near 0x5d060d ; VA=005D0582
c3_at 0xf575, 4, cmp dword [byte ebx + 0x5c], strict byte 0 ; VA=005D0587
c3_at 0xf579, 2, jne short 0x5d0594 ; VA=005D058B
c3_at 0xf57b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D058D
c3_at 0xf57d, 5, call near 0x5d0038 ; VA=005D058F
c3_at 0xf582, 3, mov eax, dword [byte ebx + 0x5c] ; VA=005D0594
c3_at 0xf585, 1, pop ebx ; VA=005D0597
c3_at 0xf586, 1, ret ; VA=005D0598
c3_at 0xf587, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D0599
c3_at 0xf58e, 3, setne al ; VA=005D05A0
c3_at 0xf591, 2, c3rr 0x84, al, al ; test al, al ; VA=005D05A3
c3_at 0xf593, 2, je short 0x5d05c2 ; VA=005D05A5
c3_at 0xf595, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D05A7
c3_at 0xf59c, 2, je short 0x5d05c2 ; VA=005D05AE
c3_at 0xf59e, 4, cmp dword [byte ebx + 0x58], strict byte 0 ; VA=005D05B0
c3_at 0xf5a2, 2, jne short 0x5d05bd ; VA=005D05B4
c3_at 0xf5a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D05B6
c3_at 0xf5a6, 5, call near 0x5d0038 ; VA=005D05B8
c3_at 0xf5ab, 3, mov eax, dword [byte ebx + 0x58] ; VA=005D05BD
c3_at 0xf5ae, 2, jmp short 0x5d060d ; VA=005D05C0
c3_at 0xf5b0, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D05C2
c3_at 0xf5b7, 3, setne dl ; VA=005D05C9
c3_at 0xf5ba, 2, c3rr 0x84, al, al ; test al, al ; VA=005D05CC
c3_at 0xf5bc, 2, je short 0x5d05e2 ; VA=005D05CE
c3_at 0xf5be, 4, cmp dword [byte ebx + 0x50], strict byte 0 ; VA=005D05D0
c3_at 0xf5c2, 2, jne short 0x5d05dd ; VA=005D05D4
c3_at 0xf5c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D05D6
c3_at 0xf5c6, 5, call near 0x5d0038 ; VA=005D05D8
c3_at 0xf5cb, 3, mov eax, dword [byte ebx + 0x50] ; VA=005D05DD
c3_at 0xf5ce, 2, jmp short 0x5d060d ; VA=005D05E0
c3_at 0xf5d0, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D05E2
c3_at 0xf5d7, 2, je short 0x5d05fd ; VA=005D05E9
c3_at 0xf5d9, 4, cmp dword [byte ebx + 0x54], strict byte 0 ; VA=005D05EB
c3_at 0xf5dd, 2, jne short 0x5d05f8 ; VA=005D05EF
c3_at 0xf5df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D05F1
c3_at 0xf5e1, 5, call near 0x5d0038 ; VA=005D05F3
c3_at 0xf5e6, 3, mov eax, dword [byte ebx + 0x54] ; VA=005D05F8
c3_at 0xf5e9, 2, jmp short 0x5d060d ; VA=005D05FB
c3_at 0xf5eb, 4, cmp dword [byte ebx + 0x4c], strict byte 0 ; VA=005D05FD
c3_at 0xf5ef, 2, jne short 0x5d060a ; VA=005D0601
c3_at 0xf5f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0603
c3_at 0xf5f3, 5, call near 0x5d0038 ; VA=005D0605
c3_at 0xf5f8, 3, mov eax, dword [byte ebx + 0x4c] ; VA=005D060A
c3_at 0xf5fb, 1, pop ebx ; VA=005D060D
c3_at 0xf5fc, 1, ret ; VA=005D060E
opaque 0xf5fd, 0x1cfa0f, 0x1
c3_at 0xf5fe, 5, mov eax, dword [dword 0x8fcdb0] ; VA=005D0610
c3_at 0xf603, 3, cmp byte [eax], strict byte 0 ; VA=005D0615
c3_at 0xf606, 2, je short 0x5d062e ; VA=005D0618
c3_at 0xf608, 5, mov eax, dword [dword 0x8fbd28] ; VA=005D061A
c3_at 0xf60d, 3, cmp byte [eax], strict byte 0 ; VA=005D061F
c3_at 0xf610, 2, je short 0x5d062e ; VA=005D0622
c3_at 0xf612, 5, mov eax, dword [dword 0x8fc748] ; VA=005D0624
c3_at 0xf617, 3, cmp byte [eax], strict byte 0 ; VA=005D0629
c3_at 0xf61a, 2, jne short 0x5d0631 ; VA=005D062C
c3_at 0xf61c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D062E
c3_at 0xf61e, 1, ret ; VA=005D0630
c3_at 0xf61f, 2, mov al, strict byte 1 ; VA=005D0631
c3_at 0xf621, 1, ret ; VA=005D0633
c3_at 0xf622, 1, push ebx ; VA=005D0634
c3_at 0xf623, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0635
c3_at 0xf625, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0637
c3_at 0xf627, 5, call near 0x5d0610 ; VA=005D0639
c3_at 0xf62c, 2, c3rr 0x84, al, al ; test al, al ; VA=005D063E
c3_at 0xf62e, 2, je short 0x5d0648 ; VA=005D0640
c3_at 0xf630, 4, cmp byte [byte ebx + 0x48], strict byte 0 ; VA=005D0642
c3_at 0xf634, 2, jne short 0x5d064c ; VA=005D0646
c3_at 0xf636, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D0648
c3_at 0xf638, 1, pop ebx ; VA=005D064A
c3_at 0xf639, 1, ret ; VA=005D064B
c3_at 0xf63a, 2, mov al, strict byte 1 ; VA=005D064C
c3_at 0xf63c, 1, pop ebx ; VA=005D064E
c3_at 0xf63d, 1, ret ; VA=005D064F
c3_at 0xf63e, 1, push ebx ; VA=005D0650
c3_at 0xf63f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0651
c3_at 0xf641, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0653
c3_at 0xf643, 5, call near 0x5d0610 ; VA=005D0655
c3_at 0xf648, 2, c3rr 0x84, al, al ; test al, al ; VA=005D065A
c3_at 0xf64a, 2, je short 0x5d0667 ; VA=005D065C
c3_at 0xf64c, 7, cmp byte [dword ebx + 0x258], strict byte 1 ; VA=005D065E
c3_at 0xf653, 2, je short 0x5d066b ; VA=005D0665
c3_at 0xf655, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D0667
c3_at 0xf657, 1, pop ebx ; VA=005D0669
c3_at 0xf658, 1, ret ; VA=005D066A
c3_at 0xf659, 2, mov al, strict byte 1 ; VA=005D066B
c3_at 0xf65b, 1, pop ebx ; VA=005D066D
c3_at 0xf65c, 1, ret ; VA=005D066E
    D7_linker_align 1
c3_at 0xf65e, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D0670
c3_at 0xf660, 2, je short 0x5d067c ; VA=005D0672
c3_at 0xf662, 7, mov byte [dword eax + 0x258], strict byte 1 ; VA=005D0674
c3_at 0xf669, 1, ret ; VA=005D067B
c3_at 0xf66a, 7, mov byte [dword eax + 0x258], strict byte 0 ; VA=005D067C
c3_at 0xf671, 1, ret ; VA=005D0683
c3_at 0xf672, 1, push ebx ; VA=005D0684
c3_at 0xf673, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0685
c3_at 0xf675, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0687
c3_at 0xf677, 5, call near 0x5d0610 ; VA=005D0689
c3_at 0xf67c, 2, c3rr 0x84, al, al ; test al, al ; VA=005D068E
c3_at 0xf67e, 2, je short 0x5d069b ; VA=005D0690
c3_at 0xf680, 7, test byte [dword ebx + 0x259], strict byte 1 ; VA=005D0692
c3_at 0xf687, 2, jne short 0x5d069f ; VA=005D0699
c3_at 0xf689, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D069B
c3_at 0xf68b, 1, pop ebx ; VA=005D069D
c3_at 0xf68c, 1, ret ; VA=005D069E
c3_at 0xf68d, 2, mov al, strict byte 1 ; VA=005D069F
c3_at 0xf68f, 1, pop ebx ; VA=005D06A1
c3_at 0xf690, 1, ret ; VA=005D06A2
    D7_linker_align 1
c3_at 0xf692, 1, push ebx ; VA=005D06A4
c3_at 0xf693, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D06A5
c3_at 0xf695, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D06A7
c3_at 0xf697, 2, je short 0x5d06b4 ; VA=005D06A9
c3_at 0xf699, 7, or byte [dword ebx + 0x259], strict byte 1 ; VA=005D06AB
c3_at 0xf6a0, 1, pop ebx ; VA=005D06B2
c3_at 0xf6a1, 1, ret ; VA=005D06B3
c3_at 0xf6a2, 7, and byte [dword ebx + 0x259], strict byte 0xfe ; VA=005D06B4
c3_at 0xf6a9, 1, pop ebx ; VA=005D06BB
c3_at 0xf6aa, 1, ret ; VA=005D06BC
    D7_linker_align 3
c3_at 0xf6ae, 1, push ebx ; VA=005D06C0
c3_at 0xf6af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D06C1
c3_at 0xf6b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D06C3
c3_at 0xf6b3, 5, call near 0x5d0610 ; VA=005D06C5
c3_at 0xf6b8, 2, c3rr 0x84, al, al ; test al, al ; VA=005D06CA
c3_at 0xf6ba, 2, je short 0x5d06d7 ; VA=005D06CC
c3_at 0xf6bc, 7, test byte [dword ebx + 0x259], strict byte 2 ; VA=005D06CE
c3_at 0xf6c3, 2, jne short 0x5d06db ; VA=005D06D5
c3_at 0xf6c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D06D7
c3_at 0xf6c7, 1, pop ebx ; VA=005D06D9
c3_at 0xf6c8, 1, ret ; VA=005D06DA
c3_at 0xf6c9, 2, mov al, strict byte 1 ; VA=005D06DB
c3_at 0xf6cb, 1, pop ebx ; VA=005D06DD
c3_at 0xf6cc, 1, ret ; VA=005D06DE
    D7_linker_align 1
c3_at 0xf6ce, 1, push ebx ; VA=005D06E0
c3_at 0xf6cf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D06E1
c3_at 0xf6d1, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D06E3
c3_at 0xf6d3, 2, je short 0x5d06f0 ; VA=005D06E5
c3_at 0xf6d5, 7, or byte [dword ebx + 0x259], strict byte 2 ; VA=005D06E7
c3_at 0xf6dc, 1, pop ebx ; VA=005D06EE
c3_at 0xf6dd, 1, ret ; VA=005D06EF
c3_at 0xf6de, 7, and byte [dword ebx + 0x259], strict byte 0xfd ; VA=005D06F0
c3_at 0xf6e5, 1, pop ebx ; VA=005D06F7
c3_at 0xf6e6, 1, ret ; VA=005D06F8
    D7_linker_align 3
c3_at 0xf6ea, 1, push ebx ; VA=005D06FC
c3_at 0xf6eb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D06FD
c3_at 0xf6ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D06FF
c3_at 0xf6ef, 5, call near 0x5d0610 ; VA=005D0701
c3_at 0xf6f4, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0706
c3_at 0xf6f6, 2, je short 0x5d0713 ; VA=005D0708
c3_at 0xf6f8, 7, test byte [dword ebx + 0x259], strict byte 4 ; VA=005D070A
c3_at 0xf6ff, 2, jne short 0x5d0717 ; VA=005D0711
c3_at 0xf701, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D0713
c3_at 0xf703, 1, pop ebx ; VA=005D0715
c3_at 0xf704, 1, ret ; VA=005D0716
c3_at 0xf705, 2, mov al, strict byte 1 ; VA=005D0717
c3_at 0xf707, 1, pop ebx ; VA=005D0719
c3_at 0xf708, 1, ret ; VA=005D071A
    D7_linker_align 1
c3_at 0xf70a, 1, push ebx ; VA=005D071C
c3_at 0xf70b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D071D
c3_at 0xf70d, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D071F
c3_at 0xf70f, 2, je short 0x5d072c ; VA=005D0721
c3_at 0xf711, 7, or byte [dword ebx + 0x259], strict byte 4 ; VA=005D0723
c3_at 0xf718, 1, pop ebx ; VA=005D072A
c3_at 0xf719, 1, ret ; VA=005D072B
c3_at 0xf71a, 7, and byte [dword ebx + 0x259], strict byte 0xfb ; VA=005D072C
c3_at 0xf721, 1, pop ebx ; VA=005D0733
c3_at 0xf722, 1, ret ; VA=005D0734
    D7_linker_align 3
c3_at 0xf726, 1, push ebx ; VA=005D0738
c3_at 0xf727, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0739
c3_at 0xf729, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D073B
c3_at 0xf72b, 5, call near 0x5d0610 ; VA=005D073D
c3_at 0xf730, 2, c3rr 0x84, al, al ; test al, al ; VA=005D0742
c3_at 0xf732, 2, je short 0x5d074f ; VA=005D0744
c3_at 0xf734, 7, test byte [dword ebx + 0x259], strict byte 8 ; VA=005D0746
c3_at 0xf73b, 2, jne short 0x5d0753 ; VA=005D074D
c3_at 0xf73d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D074F
c3_at 0xf73f, 1, pop ebx ; VA=005D0751
c3_at 0xf740, 1, ret ; VA=005D0752
c3_at 0xf741, 2, mov al, strict byte 1 ; VA=005D0753
c3_at 0xf743, 1, pop ebx ; VA=005D0755
c3_at 0xf744, 1, ret ; VA=005D0756
    D7_linker_align 1
c3_at 0xf746, 1, push ebx ; VA=005D0758
c3_at 0xf747, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0759
c3_at 0xf749, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005D075B
c3_at 0xf74b, 2, je short 0x5d0768 ; VA=005D075D
c3_at 0xf74d, 7, or byte [dword ebx + 0x259], strict byte 8 ; VA=005D075F
c3_at 0xf754, 1, pop ebx ; VA=005D0766
c3_at 0xf755, 1, ret ; VA=005D0767
c3_at 0xf756, 7, and byte [dword ebx + 0x259], strict byte 0xf7 ; VA=005D0768
c3_at 0xf75d, 1, pop ebx ; VA=005D076F
c3_at 0xf75e, 1, ret ; VA=005D0770
opaque 0xf75f, 0x1cfb71, 0x590
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 005D0774 before M
c3_at 0xfcf2, 1, push ebx ; VA=005D0D04
c3_at 0xfcf3, 1, push esi ; VA=005D0D05
c3_at 0xfcf4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005D0D06
c3_at 0xfcf6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005D0D08
c3_at 0xfcf8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005D0D0A
c3_at 0xfcfa, 5, call near 0x5d0160 ; VA=005D0D0C
c3_at 0xfcff, 5, call near 0x4c0f6c ; VA=005D0D11
c3_at 0xfd04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005D0D16
c3_at 0xfd06, 1, pop esi ; VA=005D0D18
c3_at 0xfd07, 1, pop ebx ; VA=005D0D19
c3_at 0xfd08, 1, ret ; VA=005D0D1A
opaque 0xfd09, 0x1d011b, 0x1
c3_at 0xfd0a, 1, push ebp ; VA=005D0D1C
c3_at 0xfd0b, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005D0D1D
c3_at 0xfd0d, 5, mov ecx, strict dword 0x14 ; VA=005D0D1F
c3_at 0xfd12, 2, push strict byte 0 ; VA=005D0D24
c3_at 0xfd14, 2, push strict byte 0 ; VA=005D0D26
c3_at 0xfd16, 1, dec ecx ; VA=005D0D28
c3_at 0xfd17, 2, jne short 0x5d0d24 ; VA=005D0D29
c3_at 0xfd19, 1, push ebx ; VA=005D0D2B
c3_at 0xfd1a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005D0D2C
c3_at 0xfd1c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005D0D2E
c3_at 0xfd1e, 1, push ebp ; VA=005D0D30
c3_at 0xfd1f, 5, push strict dword 0x5d11ea ; VA=005D0D31
c3_at 0xfd24, 3, push dword fs:[eax] ; VA=005D0D36
c3_at 0xfd27, 3, mov dword fs:[eax], esp ; VA=005D0D39
c3_at 0xfd2a, 3, lea edx, [byte ebp - 4] ; VA=005D0D3C
c3_at 0xfd2d, 6, mov eax, dword [dword ebx + 0x9c] ; VA=005D0D3F
c3_at 0xfd33, 5, call near 0x89a764 ; VA=005D0D45
c3_at 0xfd38, 3, mov edx, dword [byte ebp - 4] ; VA=005D0D4A
c3_at 0xfd3b, 6, lea eax, [dword ebx + 0x13c] ; VA=005D0D4D
c3_at 0xfd41, 5, call near 0x405454 ; VA=005D0D53
c3_at 0xfd46, 3, lea edx, [byte ebp - 8] ; VA=005D0D58
c3_at 0xfd49, 6, mov eax, dword [dword ebx + 0xa0] ; VA=005D0D5B
c3_at 0xfd4f, 5, call near 0x89a764 ; VA=005D0D61
c3_at 0xfd54, 3, mov edx, dword [byte ebp - 8] ; VA=005D0D66
c3_at 0xfd57, 6, lea eax, [dword ebx + 0x140] ; VA=005D0D69
c3_at 0xfd5d, 5, call near 0x405454 ; VA=005D0D6F
c3_at 0xfd62, 3, lea edx, [byte ebp - 0xc] ; VA=005D0D74
c3_at 0xfd65, 6, mov eax, dword [dword ebx + 0xa4] ; VA=005D0D77
c3_at 0xfd6b, 5, call near 0x89a764 ; VA=005D0D7D
c3_at 0xfd70, 3, mov edx, dword [byte ebp - 0xc] ; VA=005D0D82
c3_at 0xfd73, 6, lea eax, [dword ebx + 0x144] ; VA=005D0D85
c3_at 0xfd79, 5, call near 0x405454 ; VA=005D0D8B
c3_at 0xfd7e, 3, lea edx, [byte ebp - 0x10] ; VA=005D0D90
c3_at 0xfd81, 6, mov eax, dword [dword ebx + 0xa8] ; VA=005D0D93
c3_at 0xfd87, 5, call near 0x89a764 ; VA=005D0D99
c3_at 0xfd8c, 3, mov edx, dword [byte ebp - 0x10] ; VA=005D0D9E
c3_at 0xfd8f, 6, lea eax, [dword ebx + 0x148] ; VA=005D0DA1
c3_at 0xfd95, 5, call near 0x405454 ; VA=005D0DA7
c3_at 0xfd9a, 3, lea edx, [byte ebp - 0x14] ; VA=005D0DAC
c3_at 0xfd9d, 6, mov eax, dword [dword ebx + 0xac] ; VA=005D0DAF
c3_at 0xfda3, 5, call near 0x89a764 ; VA=005D0DB5
c3_at 0xfda8, 3, mov edx, dword [byte ebp - 0x14] ; VA=005D0DBA
c3_at 0xfdab, 6, lea eax, [dword ebx + 0x14c] ; VA=005D0DBD
c3_at 0xfdb1, 5, call near 0x405454 ; VA=005D0DC3
c3_at 0xfdb6, 3, lea edx, [byte ebp - 0x18] ; VA=005D0DC8
c3_at 0xfdb9, 6, mov eax, dword [dword ebx + 0xb0] ; VA=005D0DCB
c3_at 0xfdbf, 5, call near 0x89a764 ; VA=005D0DD1
c3_at 0xfdc4, 3, mov edx, dword [byte ebp - 0x18] ; VA=005D0DD6
c3_at 0xfdc7, 6, lea eax, [dword ebx + 0x150] ; VA=005D0DD9
c3_at 0xfdcd, 5, call near 0x405454 ; VA=005D0DDF
c3_at 0xfdd2, 3, lea edx, [byte ebp - 0x1c] ; VA=005D0DE4
c3_at 0xfdd5, 6, mov eax, dword [dword ebx + 0xb4] ; VA=005D0DE7
c3_at 0xfddb, 5, call near 0x89a764 ; VA=005D0DED
c3_at 0xfde0, 3, mov edx, dword [byte ebp - 0x1c] ; VA=005D0DF2
c3_at 0xfde3, 6, lea eax, [dword ebx + 0x154] ; VA=005D0DF5
c3_at 0xfde9, 5, call near 0x405454 ; VA=005D0DFB
c3_at 0xfdee, 3, lea edx, [byte ebp - 0x20] ; VA=005D0E00
c3_at 0xfdf1, 6, mov eax, dword [dword ebx + 0xb8] ; VA=005D0E03
c3_at 0xfdf7, 5, call near 0x89a764 ; VA=005D0E09
c3_at 0xfdfc, 3, mov edx, dword [byte ebp - 0x20] ; VA=005D0E0E
c3_at 0xfdff, 6, lea eax, [dword ebx + 0x158] ; VA=005D0E11
c3_at 0xfe05, 5, call near 0x405454 ; VA=005D0E17
c3_at 0xfe0a, 3, lea edx, [byte ebp - 0x24] ; VA=005D0E1C
c3_at 0xfe0d, 6, mov eax, dword [dword ebx + 0xbc] ; VA=005D0E1F
c3_at 0xfe13, 5, call near 0x89a764 ; VA=005D0E25
c3_at 0xfe18, 3, mov edx, dword [byte ebp - 0x24] ; VA=005D0E2A
c3_at 0xfe1b, 6, lea eax, [dword ebx + 0x15c] ; VA=005D0E2D
c3_at 0xfe21, 5, call near 0x405454 ; VA=005D0E33
c3_at 0xfe26, 3, lea edx, [byte ebp - 0x28] ; VA=005D0E38
c3_at 0xfe29, 6, mov eax, dword [dword ebx + 0xc0] ; VA=005D0E3B
c3_at 0xfe2f, 5, call near 0x89a764 ; VA=005D0E41
c3_at 0xfe34, 3, mov edx, dword [byte ebp - 0x28] ; VA=005D0E46
c3_at 0xfe37, 6, lea eax, [dword ebx + 0x160] ; VA=005D0E49
c3_at 0xfe3d, 5, call near 0x405454 ; VA=005D0E4F
c3_at 0xfe42, 3, lea edx, [byte ebp - 0x2c] ; VA=005D0E54
c3_at 0xfe45, 6, mov eax, dword [dword ebx + 0xc4] ; VA=005D0E57
c3_at 0xfe4b, 5, call near 0x89a764 ; VA=005D0E5D
c3_at 0xfe50, 3, mov edx, dword [byte ebp - 0x2c] ; VA=005D0E62
c3_at 0xfe53, 6, lea eax, [dword ebx + 0x164] ; VA=005D0E65
c3_at 0xfe59, 5, call near 0x405454 ; VA=005D0E6B
c3_at 0xfe5e, 3, lea edx, [byte ebp - 0x30] ; VA=005D0E70
c3_at 0xfe61, 6, mov eax, dword [dword ebx + 0xc8] ; VA=005D0E73
c3_at 0xfe67, 5, call near 0x89a764 ; VA=005D0E79
c3_at 0xfe6c, 3, mov edx, dword [byte ebp - 0x30] ; VA=005D0E7E
c3_at 0xfe6f, 6, lea eax, [dword ebx + 0x168] ; VA=005D0E81
c3_at 0xfe75, 5, call near 0x405454 ; VA=005D0E87
c3_at 0xfe7a, 3, lea edx, [byte ebp - 0x34] ; VA=005D0E8C
c3_at 0xfe7d, 6, mov eax, dword [dword ebx + 0xcc] ; VA=005D0E8F
c3_at 0xfe83, 5, call near 0x89a764 ; VA=005D0E95
c3_at 0xfe88, 3, mov edx, dword [byte ebp - 0x34] ; VA=005D0E9A
c3_at 0xfe8b, 6, lea eax, [dword ebx + 0x16c] ; VA=005D0E9D
c3_at 0xfe91, 5, call near 0x405454 ; VA=005D0EA3
c3_at 0xfe96, 3, lea edx, [byte ebp - 0x38] ; VA=005D0EA8
c3_at 0xfe99, 6, mov eax, dword [dword ebx + 0xd0] ; VA=005D0EAB
c3_at 0xfe9f, 5, call near 0x89a764 ; VA=005D0EB1
c3_at 0xfea4, 3, mov edx, dword [byte ebp - 0x38] ; VA=005D0EB6
c3_at 0xfea7, 6, lea eax, [dword ebx + 0x170] ; VA=005D0EB9
c3_at 0xfead, 5, call near 0x405454 ; VA=005D0EBF
c3_at 0xfeb2, 3, lea edx, [byte ebp - 0x3c] ; VA=005D0EC4
c3_at 0xfeb5, 6, mov eax, dword [dword ebx + 0xd4] ; VA=005D0EC7
c3_at 0xfebb, 5, call near 0x89a764 ; VA=005D0ECD
c3_at 0xfec0, 3, mov edx, dword [byte ebp - 0x3c] ; VA=005D0ED2
c3_at 0xfec3, 6, lea eax, [dword ebx + 0x174] ; VA=005D0ED5
c3_at 0xfec9, 5, call near 0x405454 ; VA=005D0EDB
c3_at 0xfece, 3, lea edx, [byte ebp - 0x40] ; VA=005D0EE0
c3_at 0xfed1, 6, mov eax, dword [dword ebx + 0xd8] ; VA=005D0EE3
c3_at 0xfed7, 5, call near 0x89a764 ; VA=005D0EE9
c3_at 0xfedc, 3, mov edx, dword [byte ebp - 0x40] ; VA=005D0EEE
c3_at 0xfedf, 6, lea eax, [dword ebx + 0x178] ; VA=005D0EF1
c3_at 0xfee5, 5, call near 0x405454 ; VA=005D0EF7
c3_at 0xfeea, 3, lea edx, [byte ebp - 0x44] ; VA=005D0EFC
c3_at 0xfeed, 6, mov eax, dword [dword ebx + 0xdc] ; VA=005D0EFF
c3_at 0xfef3, 5, call near 0x89a764 ; VA=005D0F05
c3_at 0xfef8, 3, mov edx, dword [byte ebp - 0x44] ; VA=005D0F0A
c3_at 0xfefb, 6, lea eax, [dword ebx + 0x17c] ; VA=005D0F0D
c3_at 0xff01, 5, call near 0x405454 ; VA=005D0F13
c3_at 0xff06, 3, lea edx, [byte ebp - 0x48] ; VA=005D0F18
c3_at 0xff09, 6, mov eax, dword [dword ebx + 0xe0] ; VA=005D0F1B
c3_at 0xff0f, 5, call near 0x89a764 ; VA=005D0F21
c3_at 0xff14, 3, mov edx, dword [byte ebp - 0x48] ; VA=005D0F26
c3_at 0xff17, 6, lea eax, [dword ebx + 0x180] ; VA=005D0F29
c3_at 0xff1d, 5, call near 0x405454 ; VA=005D0F2F
c3_at 0xff22, 3, lea edx, [byte ebp - 0x4c] ; VA=005D0F34
c3_at 0xff25, 6, mov eax, dword [dword ebx + 0xe4] ; VA=005D0F37
c3_at 0xff2b, 5, call near 0x89a764 ; VA=005D0F3D
c3_at 0xff30, 3, mov edx, dword [byte ebp - 0x4c] ; VA=005D0F42
c3_at 0xff33, 6, lea eax, [dword ebx + 0x184] ; VA=005D0F45
c3_at 0xff39, 5, call near 0x405454 ; VA=005D0F4B
c3_at 0xff3e, 3, lea edx, [byte ebp - 0x50] ; VA=005D0F50
c3_at 0xff41, 6, mov eax, dword [dword ebx + 0xe8] ; VA=005D0F53
c3_at 0xff47, 5, call near 0x89a764 ; VA=005D0F59
c3_at 0xff4c, 3, mov edx, dword [byte ebp - 0x50] ; VA=005D0F5E
c3_at 0xff4f, 6, lea eax, [dword ebx + 0x188] ; VA=005D0F61
c3_at 0xff55, 5, call near 0x405454 ; VA=005D0F67
c3_at 0xff5a, 3, lea edx, [byte ebp - 0x54] ; VA=005D0F6C
c3_at 0xff5d, 6, mov eax, dword [dword ebx + 0xec] ; VA=005D0F6F
c3_at 0xff63, 5, call near 0x89a764 ; VA=005D0F75
c3_at 0xff68, 3, mov edx, dword [byte ebp - 0x54] ; VA=005D0F7A
c3_at 0xff6b, 6, lea eax, [dword ebx + 0x18c] ; VA=005D0F7D
c3_at 0xff71, 5, call near 0x405454 ; VA=005D0F83
c3_at 0xff76, 3, lea edx, [byte ebp - 0x58] ; VA=005D0F88
c3_at 0xff79, 6, mov eax, dword [dword ebx + 0xf0] ; VA=005D0F8B
c3_at 0xff7f, 5, call near 0x89a764 ; VA=005D0F91
c3_at 0xff84, 3, mov edx, dword [byte ebp - 0x58] ; VA=005D0F96
c3_at 0xff87, 6, lea eax, [dword ebx + 0x190] ; VA=005D0F99
c3_at 0xff8d, 5, call near 0x405454 ; VA=005D0F9F
c3_at 0xff92, 3, lea edx, [byte ebp - 0x5c] ; VA=005D0FA4
c3_at 0xff95, 6, mov eax, dword [dword ebx + 0xf4] ; VA=005D0FA7
c3_at 0xff9b, 5, call near 0x89a764 ; VA=005D0FAD
c3_at 0xffa0, 3, mov edx, dword [byte ebp - 0x5c] ; VA=005D0FB2
c3_at 0xffa3, 6, lea eax, [dword ebx + 0x194] ; VA=005D0FB5
c3_at 0xffa9, 5, call near 0x405454 ; VA=005D0FBB
c3_at 0xffae, 3, lea edx, [byte ebp - 0x60] ; VA=005D0FC0
c3_at 0xffb1, 6, mov eax, dword [dword ebx + 0xf8] ; VA=005D0FC3
c3_at 0xffb7, 5, call near 0x89a764 ; VA=005D0FC9
c3_at 0xffbc, 3, mov edx, dword [byte ebp - 0x60] ; VA=005D0FCE
c3_at 0xffbf, 6, lea eax, [dword ebx + 0x198] ; VA=005D0FD1
c3_at 0xffc5, 5, call near 0x405454 ; VA=005D0FD7
c3_at 0xffca, 3, lea edx, [byte ebp - 0x64] ; VA=005D0FDC
c3_at 0xffcd, 6, mov eax, dword [dword ebx + 0xfc] ; VA=005D0FDF
c3_at 0xffd3, 5, call near 0x89a764 ; VA=005D0FE5
c3_at 0xffd8, 3, mov edx, dword [byte ebp - 0x64] ; VA=005D0FEA
c3_at 0xffdb, 6, lea eax, [dword ebx + 0x19c] ; VA=005D0FED
c3_at 0xffe1, 5, call near 0x405454 ; VA=005D0FF3
c3_at 0xffe6, 3, lea edx, [byte ebp - 0x68] ; VA=005D0FF8
c3_at 0xffe9, 6, mov eax, dword [dword ebx + 0x100] ; VA=005D0FFB
c3_at 0xffef, 5, call near 0x89a764 ; VA=005D1001
c3_at 0xfff4, 3, mov edx, dword [byte ebp - 0x68] ; VA=005D1006
c3_at 0xfff7, 6, lea eax, [dword ebx + 0x1a0] ; VA=005D1009
c3_at 0xfffd, 5, call near 0x405454 ; VA=005D100F
