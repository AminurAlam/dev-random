#!/usr/bin/env -S jq -s -f

group_by(.)
| map([.[0], . | length])
| sort_by(.[1])
| (.[:3], .[-3:])
| map(.[0])
| reduce .[] as $gizmo (1; $gizmo * .)
