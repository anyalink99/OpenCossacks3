// Owned-process probe. All engine calls run synchronously on the window thread.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <cstdio>
#include <cstring>
#include <cmath>
#include <cstdint>

static WNDPROC previous;
static UINT message_id;
static HWND window_handle;
static volatile LONG completed;
struct Result {
    DWORD pid,worker_thread,engine_thread,error;
    int ready,count_before,count_after,modes[3],smoothing,moving,entry_jump;
    int idle_control_restored,natural_bounded,natural_skip_height,natural_progress_enabled;
    float before_x,requested_x,after_x,destination_x,natural_destination_x;
};
static Result result;
template<class T> static T& field(void* p,unsigned offset) { return *reinterpret_cast<T*>(static_cast<char*>(p)+offset); }
struct DelphiString { int refs,length; char text[21]; };
static DelphiString name_a={-1,18,"C3ProbeOriginal016"};
static DelphiString name_b={-1,18,"C3ProbeModified016"};

static void* camera;
static void* manager;
static void* target_transform;
static unsigned char old_smooth;
static unsigned char old_idle_control;
static float old_duration;
struct Sample { float elapsed,smooth_x,transform_x;int moving;DWORD ms; };
static Sample natural_samples[32],manual_samples[7],frame_samples[7];
static int natural_count,manual_count,frame_count;
static Sample sample() {
    Sample s={field<float>(camera,0x130),field<float>(camera,0x30c),field<float>(target_transform,0x1c),field<unsigned char>(camera,0x164),GetTickCount()};return s;
}
static void update_native(void* object,double* dt) {
    __asm {
        mov eax,object
        mov edx,dt
        mov ecx,0x7a66d0
        call ecx
    }
}
struct ProgressTime { double delta,new_time; };
static void frame_native(void* object,ProgressTime* times) {
    __asm {
        mov eax,object
        mov edx,times
        mov ecx,0x7a6430
        call ecx
    }
}
static void run_engine(WPARAM stage) {
    result.engine_thread=GetCurrentThreadId();
    using Named=void(__stdcall*)(const char*);
    auto add=reinterpret_cast<Named>(0x5ffe40);
    auto save=reinterpret_cast<Named>(0x5ffee0);
    auto load=reinterpret_cast<Named>(0x600390);
    auto remove=reinterpret_cast<Named>(0x600508);
    auto set_smooth=reinterpret_cast<void(__stdcall*)(unsigned char)>(0x6005b8);
    auto get_smooth=reinterpret_cast<unsigned char(__stdcall*)()>(0x6005f4);
    auto count=reinterpret_cast<int(__stdcall*)()>(0x5ffe7c);
    if(stage==1) {if(camera&&natural_count<32)natural_samples[natural_count++]=sample();return;}
    if(stage==2) {
        set_smooth(0);load(name_a.text);set_smooth(1);load(name_b.text);
        manual_samples[manual_count++]=sample();double dt=0.1;
        for(int i=0;i<6;++i){update_native(camera,&dt);manual_samples[manual_count++]=sample();}
        return;
    }
    if(stage==3) {
        set_smooth(0);load(name_a.text);remove(name_b.text);remove(name_a.text);set_smooth(old_smooth);
        field<unsigned char>(camera,0x26c)=old_idle_control;
        result.idle_control_restored=field<unsigned char>(camera,0x26c)==old_idle_control;
        field<float>(manager,0x114)=old_duration;result.count_after=count();return;
    }
    if(reinterpret_cast<uintptr_t>(GetModuleHandleA(nullptr))!=0x400000){result.error=1;return;}
    void* root=reinterpret_cast<void*(__cdecl*)()>(0x705944)();if(!root)return;
    void* sub=field<void*>(root,0x4c);if(!sub)return;
    void* bridge=field<void*>(sub,0x58);if(!bridge)return;
    void* owner=field<void*>(bridge,0x34);if(!owner)return;
    manager=field<void*>(owner,0xbc);if(!manager)return;
    camera=field<void*>(manager,0x11c);if(!camera)return;
    for(int i=0;i<3;++i)result.modes[i]=field<unsigned char>(camera,0x1c9+i);
    if(result.modes[0]||result.modes[1]||result.modes[2])return;
    void* target=field<void*>(camera,0xb4);if(!target)return;
    target_transform=field<void*>(target,0x44);if(!target_transform)return;
    result.count_before=count();if(result.count_before<0||result.count_before>10000){result.error=2;return;}
    if(field<void*>(camera,0x2f0)){result.error=9;return;}
    void** items=field<void**>(manager,4);
    for(int i=0;i<result.count_before;++i) {
        unsigned char length=field<unsigned char>(items[i],0);
        if((length==name_a.length&&!memcmp(static_cast<char*>(items[i])+1,name_a.text,length))||
           (length==name_b.length&&!memcmp(static_cast<char*>(items[i])+1,name_b.text,length))){result.error=3;return;}
    }
    old_smooth=get_smooth();old_duration=field<float>(manager,0x114);
    old_idle_control=field<unsigned char>(camera,0x26c);
    add(name_a.text);save(name_a.text);add(name_b.text);save(name_b.text);
    if(count()!=result.count_before+2){result.error=4;return;}
    items=field<void**>(manager,4);void* preset=items[result.count_before+1];
    result.before_x=field<float>(target_transform,0x1c);result.requested_x=result.before_x+128.0f;
    if(!std::isfinite(result.before_x)){result.error=5;return;}
    field<float>(preset,0x18)=result.requested_x;
    field<float>(manager,0x114)=600.0f;
    set_smooth(1);result.smoothing=get_smooth();load(name_b.text);
    result.after_x=field<float>(target_transform,0x1c);result.destination_x=field<float>(camera,0x158);
    result.moving=field<unsigned char>(camera,0x164);result.ready=1;
    natural_samples[natural_count++]=sample();
    manual_samples[manual_count++]=sample();double dt=0.1;
    for(int i=0;i<6;++i){update_native(camera,&dt);manual_samples[manual_count++]=sample();}
    // Exercise the full native camera callback, including transform application.
    unsigned char old_bounded=field<unsigned char>(camera,0x31c);
    unsigned char old_skip=field<unsigned char>(camera,0x31d);
    unsigned char old_enable=field<unsigned char>(camera,0x31e);
    field<unsigned char>(camera,0x31c)=0;field<unsigned char>(camera,0x31d)=1;field<unsigned char>(camera,0x31e)=1;
    set_smooth(0);load(name_a.text);set_smooth(1);load(name_b.text);
    frame_samples[frame_count++]=sample();ProgressTime times={0.1,0.0};
    for(int i=0;i<6;++i){times.new_time+=times.delta;frame_native(camera,&times);frame_samples[frame_count++]=sample();}
    field<unsigned char>(camera,0x31c)=old_bounded;field<unsigned char>(camera,0x31d)=old_skip;field<unsigned char>(camera,0x31e)=old_enable;
    result.natural_bounded=old_bounded;result.natural_skip_height=old_skip;result.natural_progress_enabled=old_enable;
    // Return to the original view, then let the actual engine timer drive motion.
    // Use a local in-bounds move and suspend idle manual control so that a
    // message sample after the stop still observes the transition endpoint.
    // Bounds, terrain, frame callback and natural delta time remain native.
    field<float>(preset,0x18)=result.before_x+8.0f;
    field<unsigned char>(camera,0x26c)=0;
    set_smooth(0);load(name_a.text);set_smooth(1);load(name_b.text);
    result.natural_destination_x=field<float>(camera,0x158);
    natural_count=0;natural_samples[natural_count++]=sample();
}

static LRESULT CALLBACK procedure(HWND window,UINT message,WPARAM w,LPARAM l) {
    if(message==message_id) {
        __try { run_engine(w); }
        __except(EXCEPTION_EXECUTE_HANDLER) { result.error=GetExceptionCode(); }
        InterlockedExchange(&completed,1);return 1;
    }
    return CallWindowProcA(previous,window,message,w,l);
}
static BOOL CALLBACK find_window(HWND window,LPARAM) {
    DWORD pid=0;GetWindowThreadProcessId(window,&pid);
    char title[256]={};GetWindowTextA(window,title,sizeof(title));
    if(pid==GetCurrentProcessId()&&!GetParent(window)&&IsWindowVisible(window)&&!_stricmp(title,"Cossacks 3")) {
        window_handle=window;return FALSE;
    }
    return TRUE;
}
static DWORD WINAPI worker(void*) {
    result.pid=GetCurrentProcessId();result.worker_thread=GetCurrentThreadId();
    name_a.length=static_cast<int>(strlen(name_a.text));name_b.length=static_cast<int>(strlen(name_b.text));
    for(int i=0;i<60&&!window_handle;++i){EnumWindows(find_window,0);if(!window_handle)Sleep(500);}
    if(window_handle) {
        message_id=RegisterWindowMessageA("C3CameraOwnedRuntimeProbe.20261023.v1");
        SetLastError(0);
        previous=reinterpret_cast<WNDPROC>(SetWindowLongPtrA(window_handle,GWLP_WNDPROC,reinterpret_cast<LONG_PTR>(procedure)));
        if(!previous||!message_id)result.error=6;
        else for(int i=0;i<30;++i) {
            InterlockedExchange(&completed,0);
            DWORD_PTR ignored=0;
            auto sent=SendMessageTimeoutA(window_handle,message_id,0,0,SMTO_ABORTIFHUNG|SMTO_BLOCK,5000,&ignored);
            if(!sent||!completed)return 7; // Do not race a still-running callback or retry it.
            if(result.ready||result.error)break;
            Sleep(500);
        }
        if(result.ready&&!result.error) {
            for(int i=0;i<24;++i) {
                Sleep(50);DWORD_PTR ignored=0;InterlockedExchange(&completed,0);
                if(!SendMessageTimeoutA(window_handle,message_id,1,0,SMTO_ABORTIFHUNG|SMTO_BLOCK,5000,&ignored)||!completed)return 9;
            }
            DWORD_PTR ignored=0;InterlockedExchange(&completed,0);
            if(!SendMessageTimeoutA(window_handle,message_id,3,0,SMTO_ABORTIFHUNG|SMTO_BLOCK,5000,&ignored)||!completed)return 10;
        }
        if(previous)SetWindowLongPtrA(window_handle,GWLP_WNDPROC,reinterpret_cast<LONG_PTR>(previous));
    } else result.error=8;
    char path[MAX_PATH];GetModuleFileNameA(nullptr,path,sizeof(path));
    char* slash=strrchr(path,'\\');if(!slash)return 1;strcpy_s(slash+1,sizeof(path)-(slash+1-path),"camera-probe.json");
    FILE* file=nullptr;fopen_s(&file,path,"wb");
    if(file) {
        fprintf(file,"{\"pid\":%lu,\"worker_thread\":%lu,\"engine_thread\":%lu,\"error\":%lu,\"ready\":%d,\"count_before\":%d,\"count_after\":%d,\"before_x\":%.9g,\"requested_x\":%.9g,\"destination_x\":%.9g,\"natural_destination_x\":%.9g,\"natural_idle_control_suspended\":true,\"idle_control_restored\":%s,\"natural_bounded\":%d,\"natural_skip_height\":%d,\"natural_progress_enabled\":%d,\"duration_ms\":600,\"explicit_delta_ms\":100,\"natural\":[",
            result.pid,result.worker_thread,result.engine_thread,result.error,result.ready,result.count_before,result.count_after,result.before_x,result.requested_x,result.destination_x,result.natural_destination_x,result.idle_control_restored?"true":"false",result.natural_bounded,result.natural_skip_height,result.natural_progress_enabled);
        for(int group=0;group<3;++group) {
            Sample* samples=group==0?natural_samples:group==1?manual_samples:frame_samples;int count=group==0?natural_count:group==1?manual_count:frame_count;
            if(group==1)fprintf(file,"],\"manual\":[");
            if(group==2)fprintf(file,"],\"frame\":[");
            for(int i=0;i<count;++i)fprintf(file,"%s{\"elapsed\":%.9g,\"smooth_x\":%.9g,\"transform_x\":%.9g,\"moving\":%d,\"ms\":%lu}",i?",":"",samples[i].elapsed,samples[i].smooth_x,samples[i].transform_x,samples[i].moving,samples[i].ms);
        }
        fprintf(file,"]}\n");fclose(file);
    }
    return 0;
}
BOOL WINAPI DllMain(HINSTANCE module,DWORD reason,LPVOID) {
    if(reason==DLL_PROCESS_ATTACH){DisableThreadLibraryCalls(module);HANDLE thread=CreateThread(nullptr,0,worker,nullptr,0,nullptr);if(thread)CloseHandle(thread);}
    return TRUE;
}
