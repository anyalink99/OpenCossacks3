// water_edge.cpp - seamless visual terrain extension beyond the map border.
//
// v9 - final logic (from analyzing v8 screenshot):
//   * Green strips looked thin when drawn on the FIRST glCallList (BEFORE
//     terrain) because the engine drew its own edge-smear (stretched last
//     terrain row) ON TOP of us. Fix: draw on EVERY glCallList of the main
//     viewport so the final draw runs AFTER terrain and covers the smear.
//   * Flat color looked like a plain backdrop. Capture the ACTUAL ground
//     texture: it is baked into display lists and not bound per-frame (which
//     is why frequency sampling in v7 picked UI textures). Capture binds
//     during display-list assembly (glNewList..glEndList) where ground bind
//     actually occurs.
//   * Capture camera matrices once per frame (glGetFloatv on the first
//     glCallList = world camera) and load them explicitly -> stable, no blur.
//   * Frame with a map-sized cutout (never draws over the playable map).
//     Fog off, depth off (void outside border -> frame always visible).
//   * Tile texture in WORLD coordinates -> continues the map grid.
//   * Fallback: if no texture was captured, use a color sampled from frame.
//
// IAT hooks only. Visual-only, MP-safe.

#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

typedef int (__stdcall *MapDim_t)(void);
MapDim_t p_GetMapWidth=(MapDim_t)0x006a9228;
MapDim_t p_GetMapHeight=(MapDim_t)0x006a9248;
typedef float (__stdcall *GetWaterOffset_t)(void);
GetWaterOffset_t p_GetWaterOffset=(GetWaterOffset_t)0x006039a4;

typedef void (__stdcall *glBegin_t)(unsigned int);
typedef void (__stdcall *glEnd_t)(void);
typedef void (__stdcall *glVertex3f_t)(float,float,float);
typedef void (__stdcall *glTexCoord2f_t)(float,float);
typedef void (__stdcall *glColor4f_t)(float,float,float,float);
typedef void (__stdcall *glEnable_t)(unsigned int);
typedef void (__stdcall *glDisable_t)(unsigned int);
typedef void (__stdcall *glDepthMask_t)(unsigned char);
typedef void (__stdcall *glBlendFunc_t)(unsigned int,unsigned int);
typedef void (__stdcall *glBindTexture_t)(unsigned int,unsigned int);
typedef void (__stdcall *glGetIntegerv_t)(unsigned int,int*);
typedef void (__stdcall *glGetFloatv_t)(unsigned int,float*);
typedef void (__stdcall *glReadPixels_t)(int,int,int,int,unsigned int,unsigned int,void*);
typedef void (__stdcall *glPushAttrib_t)(unsigned int);
typedef void (__stdcall *glPopAttrib_t)(void);
typedef void (__stdcall *glMatrixMode_t)(unsigned int);
typedef void (__stdcall *glLoadMatrixf_t)(const float*);
typedef void (__stdcall *glPushMatrix_t)(void);
typedef void (__stdcall *glPopMatrix_t)(void);
typedef void (__stdcall *glTexEnvi_t)(unsigned int,unsigned int,int);
typedef void (__stdcall *glClear_t)(unsigned int);
typedef void (__stdcall *glCallList_t)(unsigned int);
typedef void (__stdcall *glNewList_t)(unsigned int,unsigned int);
typedef void (__stdcall *glEndList_t)(void);
typedef int  (__stdcall *wglSwap_t)(HDC);

glBegin_t p_glBegin=0; glEnd_t p_glEnd=0; glVertex3f_t p_glVertex3f=0; glTexCoord2f_t p_glTexCoord2f=0;
glColor4f_t p_glColor4f=0; glEnable_t p_glEnable=0; glDisable_t p_glDisable=0; glDepthMask_t p_glDepthMask=0;
glBlendFunc_t p_glBlendFunc=0; glBindTexture_t p_glBindTexture=0; glGetIntegerv_t p_glGetIntegerv=0;
glGetFloatv_t p_glGetFloatv=0; glReadPixels_t p_glReadPixels=0; glPushAttrib_t p_glPushAttrib=0;
glPopAttrib_t p_glPopAttrib=0; glMatrixMode_t p_glMatrixMode=0; glLoadMatrixf_t p_glLoadMatrixf=0;
glPushMatrix_t p_glPushMatrix=0; glPopMatrix_t p_glPopMatrix=0; glTexEnvi_t p_glTexEnvi=0;
glClear_t g_orig_glClear=0; glCallList_t g_orig_glCallList=0; glNewList_t g_orig_glNewList=0;
glEndList_t g_orig_glEndList=0; glBindTexture_t g_orig_glBindTexture=0; wglSwap_t g_orig_wglSwap=0;

const unsigned int GL_QUADS=0x0007, GL_TEXTURE_2D=0x0DE1, GL_DEPTH_TEST=0x0B71,
    GL_BLEND=0x0BE2, GL_LIGHTING=0x0B50, GL_CULL_FACE=0x0B44, GL_FOG=0x0B60,
    GL_VIEWPORT=0x0BA2, GL_RGB=0x1907, GL_UNSIGNED_BYTE=0x1401,
    GL_MODELVIEW=0x1700, GL_PROJECTION=0x1701, GL_MODELVIEW_MATRIX=0x0BA6, GL_PROJECTION_MATRIX=0x0BA7,
    GL_TEXTURE_ENV=0x2300, GL_TEXTURE_ENV_MODE=0x2200, GL_MODULATE=0x2100,
    GL_CURRENT_BIT=0x1, GL_ENABLE_BIT=0x2000, GL_COLOR_BUFFER_BIT=0x4000,
    GL_DEPTH_BUFFER_BIT=0x100, GL_TEXTURE_BIT=0x40000, GL_FOG_BIT=0x80;
const unsigned int ATTRS = GL_CURRENT_BIT|GL_ENABLE_BIT|GL_COLOR_BUFFER_BIT|GL_DEPTH_BUFFER_BIT|GL_TEXTURE_BIT|GL_FOG_BIT;

struct Cfg {
    bool  enabled=false;
    float border=400.0f;      // moderate width - covers visible void without grazing blur
    float y_level=0.0f;
    float y_offset=0.0f;
    float tile_world=2.0f;
    float alpha=1.0f;
    bool  use_texture=true;
    float tint_r=0.18f, tint_g=0.32f, tint_b=0.12f;
    int   min_vp_w=600;
};
Cfg g_cfg; DWORD g_last_ini=0; bool g_was_active=false;

bool g_iat_ok=false;
volatile bool g_draw_enabled=false;
volatile bool g_mat_cap=false;          // matrices captured this frame
float g_mv[16]={0}, g_proj[16]={0};
volatile bool g_mats_valid=false;

// ground texture - frequency selection among binds during display-list build
volatile bool g_building=false;
#define TEX_SLOTS 128
volatile unsigned int g_tid[TEX_SLOTS]={0}, g_tcnt[TEX_SLOTS]={0}; volatile int g_tn=0;
volatile unsigned int g_terrain_tex=0;

// sampled color (fallback)
volatile float g_smp_r=0.18f,g_smp_g=0.32f,g_smp_b=0.12f; volatile bool g_have_smp=false;
volatile LONG g_swap_n=0, g_draws=0; DWORD g_diag_tick=0; volatile bool g_logged=false;

void tally(unsigned int id){ int n=g_tn; for(int i=0;i<n&&i<TEX_SLOTS;i++){if(g_tid[i]==id){if(g_tcnt[i]<0x3fffffff)g_tcnt[i]++;return;}} if(n<TEX_SLOTS){g_tid[n]=id;g_tcnt[n]=1;g_tn=n+1;} }
unsigned int argmax(){ unsigned int b=0,bc=0; int n=g_tn; for(int i=0;i<n&&i<TEX_SLOTS;i++)if(g_tcnt[i]>bc){bc=g_tcnt[i];b=g_tid[i];} return b; }

void draw_frame(){
    if(!p_glBegin || !g_mats_valid) return;
    int mw=0,mh=0; if(p_GetMapWidth)mw=p_GetMapWidth(); if(p_GetMapHeight)mh=p_GetMapHeight();
    if(mw<8||mw>8192||mh<8||mh>8192) return;
    float hX=mw*0.5f, hZ=mh*0.5f, oX=hX+g_cfg.border, oZ=hZ+g_cfg.border;
    float base=(g_cfg.y_level!=0.0f)?g_cfg.y_level:(p_GetWaterOffset?p_GetWaterOffset():0.0f);
    float y=base+g_cfg.y_offset, t=(g_cfg.tile_world>0.01f)?g_cfg.tile_world:2.0f;
    unsigned int tex=(g_cfg.use_texture)?g_terrain_tex:0;
    bool useTex=(tex!=0)&&p_glBindTexture&&p_glTexCoord2f;
    float r,g,b; if(useTex){r=g=b=1;} else if(g_cfg.use_texture&&g_have_smp){r=g_smp_r;g=g_smp_g;b=g_smp_b;} else {r=g_cfg.tint_r;g=g_cfg.tint_g;b=g_cfg.tint_b;}

    if(!g_logged && g_api){ g_api->log("water_edge","draw: map=%dx%d y=%.3f tex=%u smp=%d\n",mw,mh,y,tex,(int)g_have_smp); g_logged=true; }

    if(p_glPushAttrib) p_glPushAttrib(ATTRS);
    p_glDisable(GL_LIGHTING); p_glDisable(GL_CULL_FACE); p_glDisable(GL_FOG); p_glDisable(GL_DEPTH_TEST);
    if(p_glDepthMask) p_glDepthMask(0);
    p_glDisable(GL_BLEND);
    if(useTex){ p_glEnable(GL_TEXTURE_2D); p_glBindTexture(GL_TEXTURE_2D,tex); if(p_glTexEnvi)p_glTexEnvi(GL_TEXTURE_ENV,GL_TEXTURE_ENV_MODE,GL_MODULATE);}
    else p_glDisable(GL_TEXTURE_2D);
    if(p_glColor4f) p_glColor4f(r,g,b,g_cfg.alpha);

    // explicit world matrices (stable, no smear)
    p_glMatrixMode(GL_PROJECTION); p_glPushMatrix(); p_glLoadMatrixf(g_proj);
    p_glMatrixMode(GL_MODELVIEW);  p_glPushMatrix(); p_glLoadMatrixf(g_mv);

    p_glBegin(GL_QUADS);
    #define V(X,Z) do{ if(useTex)p_glTexCoord2f((X)/t,(Z)/t); p_glVertex3f((X),y,(Z)); }while(0)
    V(-oX,-oZ); V(oX,-oZ); V(oX,-hZ); V(-oX,-hZ);   // north
    V(-oX, hZ); V(oX, hZ); V(oX, oZ); V(-oX, oZ);   // south
    V(-oX,-hZ); V(-hX,-hZ); V(-hX,hZ); V(-oX,hZ);   // west
    V( hX,-hZ); V( oX,-hZ); V( oX,hZ); V( hX,hZ);   // east
    #undef V
    p_glEnd();

    p_glMatrixMode(GL_PROJECTION); p_glPopMatrix();
    p_glMatrixMode(GL_MODELVIEW);  p_glPopMatrix();
    if(p_glDepthMask) p_glDepthMask(1);
    if(p_glPopAttrib) p_glPopAttrib();
    InterlockedIncrement(&g_draws);
}

void __stdcall hook_glClear(unsigned int m){ if(g_orig_glClear)g_orig_glClear(m); g_mat_cap=false; }
void __stdcall hook_glCallList(unsigned int l){
    if(g_orig_glCallList)g_orig_glCallList(l);
    if(!g_draw_enabled || !p_glGetIntegerv) return;
    int vp[4]={0,0,0,0}; p_glGetIntegerv(GL_VIEWPORT,vp);
    if(vp[2] < g_cfg.min_vp_w) return;            // main viewport only
    if(!g_mat_cap){ if(p_glGetFloatv){ p_glGetFloatv(GL_MODELVIEW_MATRIX,g_mv); p_glGetFloatv(GL_PROJECTION_MATRIX,g_proj); g_mats_valid=true; } g_mat_cap=true; }
    draw_frame();                                  // EVERY frame list -> final draw covers terrain/smear
}
void __stdcall hook_glNewList(unsigned int list,unsigned int mode){ if(g_orig_glNewList)g_orig_glNewList(list,mode); g_building=true; }
void __stdcall hook_glEndList(void){ if(g_orig_glEndList)g_orig_glEndList(); g_building=false; }
void __stdcall hook_glBindTexture(unsigned int tgt,unsigned int id){
    if(g_orig_glBindTexture)g_orig_glBindTexture(tgt,id);
    if(g_building && id!=0 && tgt==GL_TEXTURE_2D) tally(id);   // ground texture binds during display-list assembly
}
int __stdcall hook_wglSwap(HDC hdc){
    InterlockedIncrement(&g_swap_n);
    if(p_glReadPixels && p_glGetIntegerv && (g_swap_n % 8 == 0)){
        int vp[4]={0,0,0,0}; p_glGetIntegerv(GL_VIEWPORT,vp);
        if(vp[2]>=g_cfg.min_vp_w && vp[3]>=200){
            int W=vp[2],H=vp[3]; int sx[5]={W/2,W*2/5,W*3/5,W/2,W*9/20}, sy[5]={H/3,H/3,H/3,H*2/5,H*3/10};
            int rr=0,gg=0,bb=0; for(int i=0;i<5;i++){unsigned char px[3]={0,0,0}; p_glReadPixels(sx[i],sy[i],1,1,GL_RGB,GL_UNSIGNED_BYTE,px); rr+=px[0];gg+=px[1];bb+=px[2];}
            float r=rr/5.f/255.f,g=gg/5.f/255.f,b=bb/5.f/255.f;
            if(r+g+b>0.18f){ g_smp_r=r;g_smp_g=g;g_smp_b=b;g_have_smp=true; }
        }
    }
    return g_orig_wglSwap?g_orig_wglSwap(hdc):1;
}

bool resolve_gl(){
    HMODULE gl=GetModuleHandleA("opengl32.dll"); if(!gl)gl=LoadLibraryA("opengl32.dll"); if(!gl)return false;
    p_glBegin=(glBegin_t)GetProcAddress(gl,"glBegin"); p_glEnd=(glEnd_t)GetProcAddress(gl,"glEnd");
    p_glVertex3f=(glVertex3f_t)GetProcAddress(gl,"glVertex3f"); p_glTexCoord2f=(glTexCoord2f_t)GetProcAddress(gl,"glTexCoord2f");
    p_glColor4f=(glColor4f_t)GetProcAddress(gl,"glColor4f"); p_glEnable=(glEnable_t)GetProcAddress(gl,"glEnable");
    p_glDisable=(glDisable_t)GetProcAddress(gl,"glDisable"); p_glDepthMask=(glDepthMask_t)GetProcAddress(gl,"glDepthMask");
    p_glBlendFunc=(glBlendFunc_t)GetProcAddress(gl,"glBlendFunc"); p_glBindTexture=(glBindTexture_t)GetProcAddress(gl,"glBindTexture");
    p_glGetIntegerv=(glGetIntegerv_t)GetProcAddress(gl,"glGetIntegerv"); p_glGetFloatv=(glGetFloatv_t)GetProcAddress(gl,"glGetFloatv");
    p_glReadPixels=(glReadPixels_t)GetProcAddress(gl,"glReadPixels"); p_glPushAttrib=(glPushAttrib_t)GetProcAddress(gl,"glPushAttrib");
    p_glPopAttrib=(glPopAttrib_t)GetProcAddress(gl,"glPopAttrib"); p_glMatrixMode=(glMatrixMode_t)GetProcAddress(gl,"glMatrixMode");
    p_glLoadMatrixf=(glLoadMatrixf_t)GetProcAddress(gl,"glLoadMatrixf"); p_glPushMatrix=(glPushMatrix_t)GetProcAddress(gl,"glPushMatrix");
    p_glPopMatrix=(glPopMatrix_t)GetProcAddress(gl,"glPopMatrix"); p_glTexEnvi=(glTexEnvi_t)GetProcAddress(gl,"glTexEnvi");
    return p_glBegin&&p_glEnd&&p_glVertex3f&&p_glColor4f&&p_glMatrixMode&&p_glLoadMatrixf&&p_glPushMatrix&&p_glGetFloatv;
}

void* iat_hook(const char *dll, const char *fn, void *hook){
    HMODULE base=GetModuleHandleA(nullptr); if(!base)return nullptr;
    BYTE*img=(BYTE*)base; IMAGE_DOS_HEADER*dos=(IMAGE_DOS_HEADER*)img;
    IMAGE_NT_HEADERS*nt=(IMAGE_NT_HEADERS*)(img+dos->e_lfanew);
    IMAGE_DATA_DIRECTORY id=nt->OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT];
    if(!id.VirtualAddress)return nullptr;
    HMODULE mod=GetModuleHandleA(dll); FARPROC real=mod?GetProcAddress(mod,fn):nullptr; if(!real)return nullptr;
    IMAGE_IMPORT_DESCRIPTOR*imp=(IMAGE_IMPORT_DESCRIPTOR*)(img+id.VirtualAddress);
    for(;imp->Name;imp++){
        IMAGE_THUNK_DATA*iat=(IMAGE_THUNK_DATA*)(img+imp->FirstThunk);
        for(;iat->u1.Function;iat++){
            if((FARPROC)iat->u1.Function!=real)continue;
            void*orig=(void*)iat->u1.Function; DWORD op;
            VirtualProtect(&iat->u1.Function,sizeof(void*),PAGE_READWRITE,&op);
            iat->u1.Function=(uintptr_t)hook; VirtualProtect(&iat->u1.Function,sizeof(void*),op,&op);
            return orig;
        }
    }
    return nullptr;
}

void read_cfg(){
    g_cfg.enabled=g_api->config_bool("water_edge","enabled",false);
    g_cfg.border=g_api->config_float("water_edge","border",400.0f);
    g_cfg.y_level=g_api->config_float("water_edge","y_level",0.0f);
    g_cfg.y_offset=g_api->config_float("water_edge","y_offset",0.0f);
    g_cfg.tile_world=g_api->config_float("water_edge","tile_world",2.0f);
    g_cfg.alpha=g_api->config_float("water_edge","alpha",1.0f);
    g_cfg.use_texture=g_api->config_bool("water_edge","use_texture",true);
    g_cfg.tint_r=g_api->config_float("water_edge","tint_r",0.18f);
    g_cfg.tint_g=g_api->config_float("water_edge","tint_g",0.32f);
    g_cfg.tint_b=g_api->config_float("water_edge","tint_b",0.12f);
    g_cfg.min_vp_w=g_api->config_int("water_edge","min_vp_w",600);
}

}  // namespace

static c3::PluginField FIELDS[] = {
    {"enabled","Enabled (restart required)","Seamless terrain extension beyond the map border. Hooked at load -> changing enabled requires restart.",
     c3::FT_BOOL,false,0,0,nullptr,0,0,0,0,0,nullptr,nullptr,nullptr},
    {"border","Beyond-edge width","Frame width beyond map border (world units).",c3::FT_FLOAT,false,0,400.0f,nullptr,50,8000,50,0,0,nullptr,nullptr,nullptr},
    {"y_level","Terrain Y (0=auto)","Terrain level. 0 = GetCurrentWaterOffset.",c3::FT_FLOAT,false,0,0.0f,nullptr,-10,10,0.02f,0,0,nullptr,nullptr,nullptr},
    {"y_offset","Y fine-tune","",c3::FT_FLOAT,false,0,0.0f,nullptr,-3,3,0.02f,0,0,nullptr,nullptr,nullptr},
    {"tile_world","World units per tex tile","Ground texture tile scale.",c3::FT_FLOAT,false,0,2.0f,nullptr,0.25f,64,0.25f,0,0,nullptr,nullptr,nullptr},
    {"alpha","Alpha","",c3::FT_FLOAT,false,0,1.0f,nullptr,0,1,0.05f,0,0,nullptr,nullptr,nullptr},
    {"use_texture","Use ground texture","Ground texture (captured during display-list build); otherwise sampled frame color.",c3::FT_BOOL,true,0,0,nullptr,0,0,0,0,0,nullptr,nullptr,nullptr},
    {"tint_r","Fallback tint R","",c3::FT_FLOAT,false,0,0.18f,nullptr,0,1,0.05f,0,0,nullptr,nullptr,nullptr},
    {"tint_g","Fallback tint G","",c3::FT_FLOAT,false,0,0.32f,nullptr,0,1,0.05f,0,0,nullptr,nullptr,nullptr},
    {"tint_b","Fallback tint B","",c3::FT_FLOAT,false,0,0.12f,nullptr,0,1,0.05f,0,0,nullptr,nullptr,nullptr},
    {"min_vp_w","Min viewport width","Exclude sub-viewports / minimap.",c3::FT_INT,false,600,0,nullptr,0,0,0,0,4096,nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {1,"water_edge",
    "Seamlessly extends terrain past the map edge (frame using ground texture captured from display-list assembly, drawn over edge smear). Visual-only, MP-safe.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])};

static c3::PluginManifest g_manifest = {"water_edge","9.0.0",500,0};

extern "C" {
__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void){return &SCHEMA;}
__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void){return &g_manifest;}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api){
    g_api=api; read_cfg();
    g_api->log("water_edge","init v9.0 seamless (enabled=%d)\n",(int)g_cfg.enabled);
    if(!g_cfg.enabled) return;
    if(!resolve_gl()){ g_api->log("water_edge","FAILED resolve gl\n"); return; }
    g_orig_glClear=(glClear_t)iat_hook("opengl32.dll","glClear",(void*)&hook_glClear);
    g_orig_glCallList=(glCallList_t)iat_hook("opengl32.dll","glCallList",(void*)&hook_glCallList);
    g_orig_glNewList=(glNewList_t)iat_hook("opengl32.dll","glNewList",(void*)&hook_glNewList);
    g_orig_glEndList=(glEndList_t)iat_hook("opengl32.dll","glEndList",(void*)&hook_glEndList);
    g_orig_glBindTexture=(glBindTexture_t)iat_hook("opengl32.dll","glBindTexture",(void*)&hook_glBindTexture);
    g_orig_wglSwap=(wglSwap_t)iat_hook("opengl32.dll","wglSwapBuffers",(void*)&hook_wglSwap);
    g_iat_ok = g_orig_glClear && g_orig_glCallList;
    g_api->log("water_edge","IAT: clear=%s calllist=%s newlist=%s endlist=%s bindtex=%s wglswap=%s\n",
        g_orig_glClear?"OK":"MISS",g_orig_glCallList?"OK":"MISS",g_orig_glNewList?"OK":"MISS",
        g_orig_glEndList?"OK":"MISS",g_orig_glBindTexture?"OK":"MISS",g_orig_wglSwap?"OK":"MISS");
}

__declspec(dllexport) void c3plugin_tick(void){
    DWORD now=GetTickCount();
    if(now-g_last_ini>500||g_last_ini==0){ read_cfg(); g_last_ini=now; }
    if(!g_cfg.enabled){ if(g_was_active){g_api->log("water_edge","disabled\n");g_was_active=false;} g_draw_enabled=false; return; }
    int mode=g_api->get_project_mode();
    if(mode!=2){ if(g_was_active){g_draw_enabled=false;g_was_active=false;} return; }
    if(!g_was_active){ g_api->log("water_edge","active\n"); g_was_active=true; g_diag_tick=now; g_logged=false; }
    g_draw_enabled = g_iat_ok;
    g_terrain_tex = argmax();
    if(g_diag_tick && now-g_diag_tick>3000){
        g_diag_tick=0;
        g_api->log("water_edge","DIAG: draws=%ld swaps=%ld buildTexSlots=%d terrainTex=%u smp=%d\n",
            g_draws,g_swap_n,g_tn,g_terrain_tex,(int)g_have_smp);
    }
}

__declspec(dllexport) void c3plugin_shutdown(void){
    g_draw_enabled=false;
    if(g_api) g_api->log("water_edge","shutdown (draws=%ld terrainTex=%u)\n",g_draws,g_terrain_tex);
}
}  // extern "C"

BOOL APIENTRY DllMain(HMODULE,DWORD r,LPVOID){ if(r==DLL_PROCESS_ATTACH)DisableThreadLibraryCalls(nullptr); return TRUE; }
