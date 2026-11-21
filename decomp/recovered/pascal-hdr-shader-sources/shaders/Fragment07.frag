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
uniform sampler2D colorCurveSampler;
uniform float fade;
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
   color0*=yd+color2*mulColor;
   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;
   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;
   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;
   vec3 newcolor=vec3(red, grn, blu);
   vec3 rescolor=mix(color0.xyz, newcolor, fade);
   gl_FragColor=vec4(rescolor, 1.0);
}