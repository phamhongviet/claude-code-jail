#!/usr/bin/env bash

case "$1" in
    clsd)
        cmd='claude --model sonnet --dangerously-skip-permissions'
        shift
        ;;
    clsod)
        cmd='claude --model opus --dangerously-skip-permissions'
        shift
        ;;
    *)
        cmd=''
        ;;
esac

docker run --rm -it -v claude-home:/home/node -v "$(pwd):/work" -u node -w /work claude-code-jail $cmd $@
