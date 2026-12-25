#!/bin/bash
# Database and configuration changes for the 5.5.42 update.
#
# No-op: 5.5.42 carries one web page, a plain copy under files/ - Campaign
# Monitoring sends a waiting call again when its trunk becomes known, not only
# when its status changes. Nothing to migrate, remove or reconfigure.
#
# An update.sh is mandatory in every patches/<version>/ directory, even a
# no-op like this one: see patches/README.md.

exit 0
