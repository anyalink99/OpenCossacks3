// Read-only guard diagnosis in an explicitly owned game. Native calls only on
// its window thread; no replacement state, guard bypass, or match operation.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <cstdio>
#include <cstring>
static HWND window_handle;
static WNDPROC previous;
static UINT message_id;
static DWORD engine_thread, worker_thread, fault;
static unsigned root, sub, record_manager, mode;
static int lan=-1, project=-1;
static unsigned stage;
static DWORD window_count, dispatch_error;
static int sent;
static char window_titles[1024];
static void observe() {
    engine_thread=GetCurrentThreadId();
    __try {
        stage=1;root=*reinterpret_cast<unsigned*>(0x905134);
        if(!root)return;
        stage=2;sub=*reinterpret_cast<unsigned*>(root+0x4c);
        if(!sub)return;
        stage=3;record_manager=*reinterpret_cast<unsigned*>(sub+0x6c);
        if(!record_manager)return;
        stage=4;mode=*reinterpret_cast<unsigned char*>(record_manager+0x1c);
        stage=5;lan=reinterpret_cast<unsigned char(__stdcall*)()>(0x6840a4)();
        stage=6;project=reinterpret_cast<int(__stdcall*)()>(0x6aa420)();
        stage=7;
    } __except(EXCEPTION_EXECUTE_HANDLER) {fault=GetExceptionCode();}
}
static LRESULT CALLBACK procedure(HWND w,UINT m,WPARAM a,LPARAM b) {
    if(m==message_id){observe();return 1;}
    return CallWindowProcA(previous,w,m,a,b);
}
static BOOL CALLBACK find_window(HWND w,LPARAM) {
    DWORD pid=0;GetWindowThreadProcessId(w,&pid);char title[128]={};GetWindowTextA(w,title,sizeof(title));
    if(pid==GetCurrentProcessId()&&!GetParent(w)){
        ++window_count;
        // Window titles are diagnostic text, escaped below when serialized.
        if(strlen(window_titles)+strlen(title)+2<sizeof(window_titles)){strcat_s(window_titles,title);strcat_s(window_titles,";");}
    }
    if(pid==GetCurrentProcessId()&&!GetParent(w)&&IsWindowVisible(w)&&!_stricmp(title,"Cossacks 3")){window_handle=w;return FALSE;}
    return TRUE;
}
static DWORD WINAPI worker(void*) {
    worker_thread=GetCurrentThreadId();
    for(int i=0;i<60&&!window_handle;++i){window_count=0;window_titles[0]=0;EnumWindows(find_window,0);if(!window_handle)Sleep(500);}
    if(window_handle){
        message_id=RegisterWindowMessageA("C3Camera.GuardDiagnosis.20261025");
        SetLastError(0);
        previous=reinterpret_cast<WNDPROC>(SetWindowLongPtrA(window_handle,GWLP_WNDPROC,reinterpret_cast<LONG_PTR>(procedure)));
        if(previous&&message_id){
            DWORD_PTR ignored=0;
            sent=static_cast<int>(SendMessageTimeoutA(window_handle,message_id,0,0,SMTO_ABORTIFHUNG|SMTO_BLOCK,5000,&ignored));
            dispatch_error=GetLastError();
            if(sent)SetWindowLongPtrA(window_handle,GWLP_WNDPROC,reinterpret_cast<LONG_PTR>(previous));
        }else dispatch_error=GetLastError();
    }
    char path[MAX_PATH];GetModuleFileNameA(nullptr,path,sizeof(path));char* slash=strrchr(path,'\\');if(!slash)return 4;
    strcpy_s(slash+1,sizeof(path)-(slash+1-path),"guard-probe.json");FILE* file=nullptr;fopen_s(&file,path,"wb");
    if(!file)return 5;
    fprintf(file,"{\"pid\":%lu,\"worker_thread\":%lu,\"engine_thread\":%lu,\"root\":%u,\"sub\":%u,\"record_manager\":%u,\"mode\":%u,\"lan\":%d,\"project\":%d,\"stage\":%u,\"fault\":%lu,\"window_count\":%lu,\"dispatch_sent\":%d,\"dispatch_error\":%lu,\"window_titles\":\"",GetCurrentProcessId(),worker_thread,engine_thread,root,sub,record_manager,mode,lan,project,stage,fault,window_count,sent,dispatch_error);
    for(char* c=window_titles;*c;++c){if(*c=='"'||*c=='\\')fputc('\\',file);if(static_cast<unsigned char>(*c)>=32)fputc(*c,file);}
    fprintf(file,"\"}\n");fclose(file);return 0;
}
BOOL WINAPI DllMain(HINSTANCE m,DWORD reason,LPVOID){if(reason==DLL_PROCESS_ATTACH){DisableThreadLibraryCalls(m);HANDLE t=CreateThread(nullptr,0,worker,nullptr,0,nullptr);if(t)CloseHandle(t);}return TRUE;}
