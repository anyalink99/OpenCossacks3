uniform sampler2D texUnit0;
uniform sampler2D texUnit1;
uniform sampler2D texUnit2;
uniform sampler2D texUnit3;
uniform float blurOpacity;
uniform float hdrIntencity;
uniform vec4 mulColor;
uniform float brightMax;
uniform float focalLength;
uniform float focalDNear;
uniform float focalDFar;
uniform float bright;
uniform float saturate;
uniform float contrast;
uniform float avgLumR;
uniform float avgLumG;
uniform float avgLumB;
uniform float afterBlur;
uniform float vignetteInner;
uniform float vignetteOuter;
uniform float vignetteAdjust;
uniform sampler2D colorCurveSampler;
uniform float fade;
float vignette(vec2 pos, float inner, float outer)
{
   float r=length(pos);
   r=vignetteAdjust-smoothstep(inner, outer, r);
   return r;
}
vec3 contrastSaturationBrightness(vec3 color, float brt, float sat, float con)
{
   const vec3 lumcoeff=vec3(0.2125, 0.7154, 0.0721);
   vec3 avglumin=vec3(avgLumR, avgLumG, avgLumB);
   vec3 brtcolor=color*brt;
   vec3 intensity=vec3(dot(brtcolor, lumcoeff));
   vec3 satcolor=mix(intensity, brtcolor, sat);
   vec3 concolor=mix(avglumin, satcolor, con);
   return concolor;
}
float getDepth(vec2 coord)
{
   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));
}
void main()
{
   vec4 color0=texture2D(texUnit0, gl_TexCoord[0].xy);
   vec4 color1=texture2D(texUnit1, gl_TexCoord[1].xy);
   vec4 color2=texture2D(texUnit2, gl_TexCoord[2].xy);
   float depth=getDepth(gl_TexCoord[3].xy);
   if (depth>=focalLength)
   {
      float bluramount=clamp(abs(depth-focalLength)/focalDNear, 0.0, 1.0);
      color0=mix(color0, color1, bluramount);
   }
   color0+=color1*blurOpacity;
   float yd=hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);
   color0*=yd/vignetteAdjust+color2*mulColor;
   color0.xyz=contrastSaturationBrightness(color0.xyz, bright, saturate, contrast);
   color0=mix(color0, color1, vec4(afterBlur));
   vec2 crd=2.0*gl_TexCoord[0].xy-1.0;
   color0*=vignette(crd, vignetteInner, vignetteOuter);
   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;
   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;
   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;
   vec3 newcolor=vec3(red, grn, blu);
   vec3 rescolor=mix(color0.xyz, newcolor, fade);
   gl_FragColor=vec4(rescolor, 1.0);
}