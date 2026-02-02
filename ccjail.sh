#!/usr/bin/env bash

VOLUME_NAME="claude-home"

run_container() {
    docker run --rm -it -v "$VOLUME_NAME:/home/node" -v "$(pwd):/work" -u node -w /work \
        -e 'PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/home/node/.local/bin' \
        claude-code-jail "$@"
}

ensure_volume() {
    if ! docker volume inspect "$VOLUME_NAME" &>/dev/null; then
        echo "Creating volume $VOLUME_NAME..."
        docker volume create "$VOLUME_NAME"
    fi
}

cmd_init() {
    ensure_volume
    run_container sh -c '[ -f ~/.local/bin/claude ] || curl -fsSL https://claude.ai/install.sh | bash'
}

case "$1" in
    init)
        cmd_init
        exit 0
        ;;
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

run_container $cmd "$@"
