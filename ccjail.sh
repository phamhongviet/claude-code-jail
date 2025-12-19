#!/usr/bin/env bash

case "$1" in
    csd)
        cmd='claude --model sonnet --dangerously-skip-permissions'
        shift
        ;;
    cod)
        cmd='claude --model opus --dangerously-skip-permissions'
        shift
        ;;
    csdp)
        cmd='claude --model sonnet --dangerously-skip-permissions --print'
        shift
        ;;
    codp)
        cmd='claude --model opus --dangerously-skip-permissions --print'
        shift
        ;;
    *)
        cmd=''
        ;;
esac

docker run --rm -it -v claude-home:/home/node -v "$(pwd):/work" -u node -w /work claude-code-jail $cmd $@
