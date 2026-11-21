#define PI 3.14159265
#define SAMPLES 3
#define RINGS 3
#vendor_ifdef ATI
#define SSAO_BRIGHT_FACTOR 1.0
#vendor_else
#define SSAO_BRIGHT_FACTOR 1.2
#vendor_endif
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
uniform vec2 viewPort;
uniform sampler2D colorCurveSampler;
uniform float fade;
uniform vec2 ssaoNearFar;
uniform float ssaoCap;
uniform float ssaoMultiplier;
uniform float ssaoRange;
uniform float ssaoDepthTolerance;
uniform vec3 ssaoColor;
float getDepth(vec2 coord)
{
   return 2.0*1.0*focalDFar/(focalDFar+1.0-(2.0*texture2D(texUnit3, coord).x-1.0)*(focalDFar-1.0));
}
vec2 ssaoRand(in vec2 coord)
{
   float noisex=(fract(sin(dot(coord, vec2(12.9898, 78.233)))*43758.5453));
   float noisey=(fract(sin(dot(coord, vec2(12.9898, 78.233)*2.0))*43758.5453));
   return vec2(noisex, noisey)*0.007;
}
float ssaoDepth(in vec2 coord)
{
   return (2.0*0.1)/(ssaoNearFar.y+ssaoNearFar.x-texture2D(texUnit3, coord).x*(ssaoNearFar.y-ssaoNearFar.x));
}
float ssaoCompareDepths(in float depth1, in float depth2)
{
   float diff=sqrt(clamp(1.0-(depth1-depth2)/(ssaoRange/(ssaoNearFar.y-ssaoNearFar.x)), 0.0, 1.0));
   return min(ssaoCap, max(0.0, depth1-depth2-ssaoDepthTolerance)*ssaoMultiplier)*diff;
}
float ssao()
{
   float depth=ssaoDepth(gl_TexCoord[3].st);
   float aspect=viewPort.x/viewPort.y;
   vec2 noise=ssaoRand(gl_TexCoord[3].st);
   float w=(1.0/viewPort.x)/clamp(depth, 0.05, 1.0)+(noise.x*(1.0-noise.x));
   float h=(1.0/viewPort.y)/clamp(depth, 0.05, 1.0)+(noise.y*(1.0-noise.y));
   float pw, ph, ao, s, d;
   for (int i=-RINGS; i<RINGS; i+=1)
   {
      for (int j=-SAMPLES; j<SAMPLES; j+=1)
      {
         float step=PI*2.0/float(SAMPLES*i);
         pw=(cos(float(j)*step)*float(i));
         ph=(sin(float(j)*step)*float(i))*aspect;
         d=ssaoDepth(vec2(gl_TexCoord[3].s+pw*w, gl_TexCoord[3].t+ph*h));
         ao+=ssaoCompareDepths(depth, d);
         s+=1.0;
      }
   }
   ao/=s;
   ao=1.0-ao;
   return ao;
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
   float yd=SSAO_BRIGHT_FACTOR*hdrIntencity*(hdrIntencity/brightMax+1.0)/(hdrIntencity+1.0);
   color0*=yd+color2*mulColor;
   float ao=ssao();
   color0.xyz*=(ao+ssaoColor*(1.0-ao)).xyz;
   float red=texture2D(colorCurveSampler, vec2(color0.x, 0.0)).x;
   float grn=texture2D(colorCurveSampler, vec2(color0.y, 0.0)).y;
   float blu=texture2D(colorCurveSampler, vec2(color0.z, 0.0)).z;
   vec3 newcolor=vec3(red, grn, blu);
   vec3 rescolor=mix(color0.xyz, newcolor, fade);
   gl_FragColor=vec4(rescolor, 1.0);
}