#!/bin/bash
# Database and configuration changes for the 5.6.43 update.
#
# The product is called "Call Center Community Edition" in every text it
# shows. Its files bring the name with them (plain copies under files/), but
# two texts live in files the module does not ship. They are renamed here, and
# nothing else in those files is touched:
#
#   1. The log lines (NoOp, Log) of the dialplan contexts that
#      setup/installer.php wrote into extensions_custom.conf, only between its
#      own BEGIN and END lines. Those two lines keep their text: the
#      installer, the remover and the RPM find the block by it.
#   2. The dialer's label on the dashboard, only where an earlier installer
#      wrote it. A dashboard with a label of its own (issabel-system) is left
#      alone.
#
# Idempotent: a text that was renamed no longer matches. Nothing is reloaded
# here: the updater reloads Asterisk once, at the end.
#
# An update.sh is mandatory in every patches/<version>/ directory: see
# patches/README.md.

V=5.6.43
NAME="Call Center Community Edition"
EXTENSIONS_FILE="${CC_EXTENSIONS_FILE:-/etc/asterisk/extensions_custom.conf}"
DASHBOARD_INDEX="${CC_DASHBOARD_INDEX:-/var/www/html/modules/dashboard/applets/ProcessesStatus/index.php}"

BEGIN='^; BEGIN ISSABEL CALL-CENTER CONTEXTS DO NOT REMOVE THIS LINE$'
END='^; END ISSABEL CALL-CENTER CONTEXTS DO NOT REMOVE THIS LINE$'

if [ -f "$EXTENSIONS_FILE" ]; then
    if ! sed -i --follow-symlinks "/$BEGIN/,/$END/s/Issabel CallCenter: /$NAME: /" "$EXTENSIONS_FILE"; then
        echo "$V: could not rename the log lines in $EXTENSIONS_FILE" >&2
        echo "Es: no se pudieron renombrar las líneas de log en $EXTENSIONS_FILE" >&2
        exit 1
    fi
fi

if [ -f "$DASHBOARD_INDEX" ]; then
    if ! sed -i --follow-symlinks "/\\\$arrSERVICES\\[\"Dialer\"\\]\\[\"name_service\"\\]/s/\"Issabel Call Center Service\"/\"$NAME\"/" "$DASHBOARD_INDEX"; then
        echo "$V: could not rename the dialer in $DASHBOARD_INDEX" >&2
        echo "Es: no se pudo renombrar el dialer en $DASHBOARD_INDEX" >&2
        exit 1
    fi
fi

echo "$V: the product name is now $NAME | Es: el nombre del producto ahora es $NAME"
exit 0
