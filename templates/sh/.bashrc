# shellcheck shell=bash
if [ -n "$PS1" ]; then
      export EDITOR=vi
fi
case "$TERM" in
xterm*) echo x ;;
esac
