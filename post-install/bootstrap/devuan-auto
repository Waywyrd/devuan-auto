#!/bin/sh
### BEGIN INIT INFO
# Provides:          devuan-auto
# Required-Start:    $local_fs $network
# Required-Stop:
# Default-Start:     2 3 4 5
# Default-Stop:
# Short-Description: First-boot Devuan setup
### END INIT INFO

REPO="/opt/devuan-auto"
BOOTSTRAP="$REPO/post-install/bootstrap/install.sh"
MARKER="/var/lib/devuan-auto/completed"
LOG="/var/log/devuan-auto.log"

case "$1" in
    start)
        # Do nothing if installation already completed
        [ -f "$MARKER" ] && exit 0

        # Prepare state directory and log
        mkdir -p /var/lib/devuan-auto
        touch "$LOG"

        # Verify bootstrap script exists
        if [ ! -f "$BOOTSTRAP" ]; then
            echo "Bootstrap script not found: $BOOTSTRAP" >> "$LOG"
            exit 1
        fi

        # Wait for network and DNS
        echo "Waiting for network and DNS..." >> "$LOG"

        attempt=0

        until getent hosts deb.devuan.org >/dev/null 2>&1; do
            attempt=$((attempt + 1))

            if [ "$attempt" -ge 60 ]; then
                echo "Network unavailable. Will retry next boot." >> "$LOG"
                exit 1
            fi

            sleep 5
        done

        echo "Network ready. Starting first-boot installation..." >> "$LOG"

        # Execute bootstrap
        if bash "$BOOTSTRAP" >> "$LOG" 2>&1; then
            touch "$MARKER"
            update-rc.d -f devuan-auto remove
            echo "First-boot installation completed." >> "$LOG"
        else
            echo "Installation failed. It will retry on the next boot." >> "$LOG"
            exit 1
        fi
        ;;

    stop)
        ;;

    restart|force-reload)
        ;;

    *)
        echo "Usage: $0 {start|stop|restart}"
        exit 1
        ;;
esac

exit 0
