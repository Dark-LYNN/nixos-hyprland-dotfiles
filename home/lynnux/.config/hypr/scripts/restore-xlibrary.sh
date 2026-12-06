#!/usr/bin/env bash
python3 -c "
import json,subprocess,sys
r=subprocess.run(['hyprctl','clients','-j'],capture_output=True,text=True)
c=json.loads(r.stdout)
for x in c:
  if 'xlibrary' in x.get('title','').lower() or x.get('class','').lower()=='xlibrary':
    addr=x['address']
    w=subprocess.run(['hyprctl','activeworkspace','-j'],capture_output=True,text=True)
    cur=json.loads(w.stdout)['id']
    for cmd in [f'movetoworkspacesilent {cur},address:{addr}', f'focuswindow address:{addr}', 'bringactivetotop']:
      subprocess.run(['hyprctl','dispatch',cmd])
    sys.exit(0)
sys.exit(1)
"
