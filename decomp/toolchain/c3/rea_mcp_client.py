"""Scoped stdio MCP client for the pinned local REA experiment.

Uses the public launcher and live tools/list schemas; no Codex config edits.
Control files contain actual tools/call requests and are processed once in order.
"""
import argparse
import json
import os
from pathlib import Path
import queue
import re
import subprocess
import threading
import time

ROOT=Path(__file__).resolve().parents[2]
LOCAL=ROOT/'.local/rea-pilot-20261012'
PACKAGE=LOCAL/'tool/node_modules/rea-agents'

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--session-directory',type=Path,default=LOCAL)
    parser.add_argument('--replay',type=Path,help='Recorded ordered tool requests')
    args=parser.parse_args()
    session=args.session_directory.resolve()
    session.mkdir(parents=True,exist_ok=True)
    output=session/'mcp'
    commands=session/'commands'
    output.mkdir(exist_ok=True)
    commands.mkdir(exist_ok=True)
    if (output/'catalog.json').exists():raise ValueError('Never overwrite a recorded session')
    if args.replay:
        if any(commands.iterdir()):raise ValueError('Replay needs an empty command directory')
        for number,command in enumerate(json.loads(args.replay.read_text(encoding='utf-8')),1):
            if command['name']=='export_evidence_bundle':
                command['arguments']['path']=str(session/'evidence-bundle.json')
            path=commands/('%03d-replay.json'%number)
            command['save']=path.name
            path.write_text(json.dumps(command)+'\n',encoding='utf-8')
    env=dict(os.environ,GHIDRA_INSTALL_DIR='C:/re/ghidra',
        JAVA_HOME='C:/Program Files/Eclipse Adoptium/jdk-25.0.3.9-hotspot',
        REA_ANALYSIS_PROVIDER='ghidra',REA_GHIDRA_LANGUAGE_ID='x86:LE:32:default',
        REA_GHIDRA_COMPILER_SPEC_ID='borlanddelphi',
        REA_GHIDRA_STARTUP_TIMEOUT_MS='600000',GHIDRA_HEADLESS_MAXMEM='2G')
    messages=queue.Queue()
    stderr=open(output/'server-stderr.log','xb')
    process=subprocess.Popen(['C:/Program Files/nodejs/node.exe',str(PACKAGE/'scripts/rea.mjs'),'mcp'],
        stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=stderr,env=env,
        creationflags=getattr(subprocess,'CREATE_NO_WINDOW',0))
    def reader():
        try:
            for line in process.stdout:
                try:messages.put(json.loads(line))
                except ValueError:messages.put({'parse_error':line.decode(errors='replace')[:1000]})
        finally:messages.put({'server_closed':process.poll()})
    threading.Thread(target=reader,daemon=True).start()
    sequence=0
    def send(value):
        process.stdin.write((json.dumps(value)+'\n').encode());process.stdin.flush()
    def call(method,parameters,save):
        nonlocal sequence
        sequence+=1
        request={'jsonrpc':'2.0','id':sequence,'method':method,'params':parameters}
        start=time.perf_counter();send(request)
        while True:
            try:reply=messages.get(timeout=660)
            except queue.Empty:raise TimeoutError('MCP reply timeout: '+method)
            if reply.get('id')==sequence:break
            if 'server_closed' in reply:raise RuntimeError('REA server closed: '+str(reply))
        record={'request':request,'response':reply,'seconds':time.perf_counter()-start}
        path=output/save
        if path.exists():raise ValueError('Never overwrite '+str(path))
        path.write_text(json.dumps(record,indent=2)+'\n',encoding='utf-8')
        print(json.dumps({'saved':save,'seconds':record['seconds'],
            'rpc_error':reply.get('error'),'tool_error':reply.get('result',{}).get('isError',False)}),flush=True)
        return reply
    try:
        call('initialize',{'protocolVersion':'2025-03-26','capabilities':{},
            'clientInfo':{'name':'cossacks-rea-pilot','version':'1.0.0'}},'initialize.json')
        send({'jsonrpc':'2.0','method':'notifications/initialized'})
        call('tools/list',{},'catalog.json')
        print('READY: submit ordered JSON tool requests under '+str(commands),flush=True)
        processed=set()
        while True:
            pending=sorted(p for p in commands.glob('*.json') if p.name not in processed)
            for path in pending:
                command=json.loads(path.read_text(encoding='utf-8'))
                save=command.get('save',path.name)
                if not re.fullmatch(r'[A-Za-z0-9_.-]+\.json',save):raise ValueError('Unsafe output name')
                call('tools/call',{'name':command['name'],'arguments':command.get('arguments',{})},save)
                processed.add(path.name)
                if command['name']=='close_binary':return
            if process.poll() is not None:raise RuntimeError('REA exited')
            time.sleep(0.25)
    finally:
        process.stdin.close()
        try:process.wait(timeout=15)
        except subprocess.TimeoutExpired:
            process.terminate();process.wait(timeout=15)
        stderr.close()

if __name__=='__main__':main()
