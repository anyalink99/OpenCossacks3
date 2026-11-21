unit HDRShaderDefaults;

interface

const
  GLSLVertex01 =
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;' +
    #13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;' +
    #13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;' +
    #13#10 +
    '   gl_Position=ftransform();' +
    #13#10 +
    '}';
  GLSLVertex05 =
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;' +
    #13#10 +
    '   gl_TexCoord[1]=gl_MultiTexCoord1;' +
    #13#10 +
    '   gl_TexCoord[2]=gl_MultiTexCoord2;' +
    #13#10 +
    '   gl_TexCoord[3]=gl_MultiTexCoord3;' +
    #13#10 +
    '   gl_Position=ftransform();' +
    #13#10 +
    '}';
  GLSLFragment01 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment02 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment03 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment04 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment05 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment06 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment07 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment08 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment09 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment10 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment11 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment12 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment13 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment14 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment15 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment16 =
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment17 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment18 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   gl_FragColor=color0;' +
    #13#10 +
    '}';
  GLSLFragment19 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd+color2*mulColor;' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';
  GLSLFragment20 =
    '#define PI 3.14159265' +
    #13#10 +
    '#define SAMPLES 3' +
    #13#10 +
    '#define RINGS 3' +
    #13#10 +
    '#vendor_ifdef ATI' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.0' +
    #13#10 +
    '#vendor_else' +
    #13#10 +
    '#define SSAO_BRIGHT_FACTOR 1.2' +
    #13#10 +
    '#vendor_endif' +
    #13#10 +
    'uniform sampler2D texUnit0;' +
    #13#10 +
    'uniform sampler2D texUnit1;' +
    #13#10 +
    'uniform sampler2D texUnit2;' +
    #13#10 +
    'uniform sampler2D texUnit3;' +
    #13#10 +
    'uniform float blurOpacity;' +
    #13#10 +
    'uniform float hdrIntencity;' +
    #13#10 +
    'uniform vec4 mulColor;' +
    #13#10 +
    'uniform float brightMax;' +
    #13#10 +
    'uniform float focalLength;' +
    #13#10 +
    'uniform float focalDNear;' +
    #13#10 +
    'uniform float focalDFar;' +
    #13#10 +
    'uniform vec2 viewPort;' +
    #13#10 +
    'uniform float bright;' +
    #13#10 +
    'uniform float saturate;' +
    #13#10 +
    'uniform float contrast;' +
    #13#10 +
    'uniform float avgLumR;' +
    #13#10 +
    'uniform float avgLumG;' +
    #13#10 +
    'uniform float avgLumB;' +
    #13#10 +
    'uniform float afterBlur;' +
    #13#10 +
    'uniform float vignetteInner;' +
    #13#10 +
    'uniform float vignetteOuter;' +
    #13#10 +
    'uniform float vignetteAdjust;' +
    #13#10 +
    'uniform sampler2D colorCurveSampler;' +
    #13#10 +
    'uniform float fade;' +
    #13#10 +
    'uniform vec2 ssaoNearFar;' +
    #13#10 +
    'uniform float ssaoCap;' +
    #13#10 +
    'uniform float ssaoMultiplier;' +
    #13#10 +
    'uniform float ssaoRange;' +
    #13#10 +
    'uniform float ssaoDepthTolerance;' +
    #13#10 +
    'uniform vec3 ssaoColor;' +
    #13#10 +
    'float vignette(vec2 pos, float inner, float outer)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float r=length(pos);' +
    #13#10 +
    '   r=vignetteAdjust-smoothstep(inner, outer, r);' +
    #13#10 +
    '   return r;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);' +
    #13#10 +
    '   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);' +
    #13#10 +
    '   vec3 brtcolor=color*brt;' +
    #13#10 +
    '   vec3 intensity=vec3(dot(brtcolor, lumcoeff));' +
    #13#10 +
    '   vec3 satcolor=mix(intensity, brtcolor, sat);' +
    #13#10 +
    '   vec3 concolor=mix(avglumin, satcolor, con);' +
    #13#10 +
    '   return concolor;' +
    #13#10 +
    '}' +
    #13#10 +
    'float getDepth(vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));' +
    #13#10 +
    '}' +
    #13#10 +
    'vec2 ssaoRand(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));' +
    #13#10 +
    '   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));' +
    #13#10 +
    '   return vec2(noisex, noisey)*0.007;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoDepth(in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNea' +
    'rFar.x));' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssaoCompareDepths(in float depth1, in float depth2)' +
    #13#10 +
    '{' +
    #13#10 +
    '   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));' +
    #13#10 +
    '   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;' +
    #13#10 +
    '}' +
    #13#10 +
    'float ssao()' +
    #13#10 +
    '{' +
    #13#10 +
    '   float depth=ssaoDepth(gl_TexCoord[3].st);' +
    #13#10 +
    '   float aspect=viewPort.x/viewPort.y;' +
    #13#10 +
    '   vec2 noise=ssaoRand(gl_TexCoord[3].st);' +
    #13#10 +
    '   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));' +
    #13#10 +
    '   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));' +
    #13#10 +
    '   float pw, ph, ao, s, d;' +
    #13#10 +
    '   for (int i=-RINGS; i<RINGS; i+=1)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      for (int j=-SAMPLES; j<SAMPLES; j+=1)' +
    #13#10 +
    '      {' +
    #13#10 +
    '         float step=PI*2.0/float(SAMPLES*i);' +
    #13#10 +
    '         pw=(cos(float(j)*step)*float(i));' +
    #13#10 +
    '         ph=(sin(float(j)*step)*float(i))*aspect;' +
    #13#10 +
    '         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));' +
    #13#10 +
    '         ao+=ssaoCompareDepths(depth, d);' +
    #13#10 +
    '         s+=1.0;' +
    #13#10 +
    '      }' +
    #13#10 +
    '   }' +
    #13#10 +
    '   ao/=s;' +
    #13#10 +
    '   ao=1.0-ao;' +
    #13#10 +
    '   return ao;' +
    #13#10 +
    '}' +
    #13#10 +
    'vec4 fxaa(in sampler2D buf, in vec2 coord)' +
    #13#10 +
    '{' +
    #13#10 +
    '   const float FXAA_SUBPIX_SHIFT=0.0;' +
    #13#10 +
    '   const float FXAA_EDGE_SENS=1.0/64.0;' +
    #13#10 +
    '   vec2 rcpfrm=vec2(1.0/viewPort.x, 1.0/viewPort.y);' +
    #13#10 +
    '   vec2 coord_zw=coord-(rcpfrm*(0.5+FXAA_SUBPIX_SHIFT));' +
    #13#10 +
    '   vec2 c_nw=coord_zw;' +
    #13#10 +
    '   vec2 c_ne=coord_zw+(vec2(1.0, 0.0)/viewPort);' +
    #13#10 +
    '   vec2 c_sw=coord_zw+(vec2(0.0, 1.0)/viewPort);' +
    #13#10 +
    '   vec2 c_se=coord_zw+(vec2(1.0, 1.0)/viewPort);' +
    #13#10 +
    '   float d_nw=getDepth(c_nw);' +
    #13#10 +
    '   float d_ne=getDepth(c_ne);' +
    #13#10 +
    '   float d_sw=getDepth(c_sw);' +
    #13#10 +
    '   float d_se=getDepth(c_se);' +
    #13#10 +
    '   float d_m =getDepth(coord);' +
    #13#10 +
    '   float d_av=(d_nw+d_ne+d_sw+d_se)/4.0;' +
    #13#10 +
    '   float d_diff=d_m-d_av;' +
    #13#10 +
    '   if (d_diff<FXAA_EDGE_SENS)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return texture2D(buf, coord);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   const float FXAA_SPAN_MAX   = 8.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MUL = 0.0;' +
    #13#10 +
    '   const float FXAA_REDUCE_MIN = 1.0/128.0;' +
    #13#10 +
    '   vec3  luma=vec3(0.299, 0.587, 0.114);' +
    #13#10 +
    '   float luma_nw=dot(texture2D(buf, c_nw).xyz,  luma);' +
    #13#10 +
    '   float luma_ne=dot(texture2D(buf, c_ne).xyz,  luma);' +
    #13#10 +
    '   float luma_sw=dot(texture2D(buf, c_sw).xyz,  luma);' +
    #13#10 +
    '   float luma_se=dot(texture2D(buf, c_se).xyz,  luma);' +
    #13#10 +
    '   float luma_m =dot(texture2D(buf, coord).xyz, luma);' +
    #13#10 +
    '   float lumamin=min(luma_m, min(min(luma_nw, luma_ne), min(luma_sw, luma_se)));' +
    #13#10 +
    '   float lumamax=max(luma_m, max(max(luma_nw, luma_ne), max(luma_sw, luma_se)));' +
    #13#10 +
    '   vec2 dir;' +
    #13#10 +
    '   dir.x=-((luma_nw+luma_ne)-(luma_sw+luma_se));' +
    #13#10 +
    '   dir.y= ((luma_nw+luma_sw)-(luma_ne+luma_se));' +
    #13#10 +
    '   float dirreduce=max((luma_nw+luma_ne+luma_sw+luma_se)*(0.25*FXAA_REDUCE_MUL), FXAA_REDUCE_MIN);' +
    #13#10 +
    '   float rcpdirmin=1.0/(min(abs(dir.x), abs(dir.y))+dirreduce);' +
    #13#10 +
    '   dir=min(vec2(FXAA_SPAN_MAX, FXAA_SPAN_MAX), max(vec2(-FXAA_SPAN_MAX, -FXAA_SPAN_MAX), dir*rcpdirm' +
    'in))/viewPort;' +
    #13#10 +
    '   vec3 rgb_a=(1.0/2.0)*(texture2D(buf, coord.xy+dir*(1.0/3.0-0.5)).xyz+texture2D(buf, coord.xy+dir*' +
    '(2.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   vec3 rgb_b=rgb_a*(1.0/2.0)+(1.0/4.0)*(texture2D(buf, coord.xy+dir*(0.0/3.0-0.5)).xyz+texture2D(bu' +
    'f, coord.xy+dir*(3.0/3.0-0.5)).xyz);' +
    #13#10 +
    '   float luma_b=dot(rgb_b, luma);' +
    #13#10 +
    '   if((luma_b<lumamin)||(luma_b>lumamax))' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_a, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   else' +
    #13#10 +
    '   {' +
    #13#10 +
    '      return vec4(rgb_b, 1.0);' +
    #13#10 +
    '   }' +
    #13#10 +
    '}' +
    #13#10 +
    'void main()' +
    #13#10 +
    '{' +
    #13#10 +
    '   vec4 color0=fxaa(texUnit0, gl_TexCoord[0].xy);' +
    #13#10 +
    '   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);' +
    #13#10 +
    '   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);' +
    #13#10 +
    '   float ao=ssao();' +
    #13#10 +
    '   float depth=getDepth(gl_TexCoord[3].xy);' +
    #13#10 +
    '   if (depth>=focalLength)' +
    #13#10 +
    '   {' +
    #13#10 +
    '      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);' +
    #13#10 +
    '      color0=mix(color0, color1, bluramount);' +
    #13#10 +
    '   }' +
    #13#10 +
    '   color0+=color1*blurOpacity;' +
    #13#10 +
    '   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);' +
    #13#10 +
    '   color0*=yd/vignetteAdjust+color2*mulColor;' +
    #13#10 +
    '   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);' +
    #13#10 +
    '   color0=mix(color0, color1, vec4(afterBlur));' +
    #13#10 +
    '   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;' +
    #13#10 +
    '   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;' +
    #13#10 +
    '   color0*=vignette(crd, vignetteInner, vignetteOuter);' +
    #13#10 +
    '   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;' +
    #13#10 +
    '   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;' +
    #13#10 +
    '   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;' +
    #13#10 +
    '   vec3 newcolor=vec3(red, grn, blu);' +
    #13#10 +
    '   vec3 rescolor=mix(color0.xyz, newcolor, fade);' +
    #13#10 +
    '   gl_FragColor=vec4(rescolor, 1.0);' +
    #13#10 +
    '}';

implementation

end.
