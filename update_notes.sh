#!/bin/bash

DIR=$(dirname "$0")
OUTFILE=${DIR}/Meeting_Notes.md
#REALDIR=`cd "${DIR}"; pwd`

cat >"${OUTFILE}" <<END
# Meeting notes for prplMesh

These are the combined meeting notes for prplMesh, including from the daily standups.
To add a note, please add a new page with name "meetingnote_\<date\>_\<topic\>.txt" (i.e. meetingnote_20200109_testplan.txt), then run the command \`$0\` to  update the index page, and \`git commit -a\` followed by \`git push\` to publish the updated page.

Obviously, you need to do this from the command line, it cannot be generated from the web interface.

NOTE: DO NOT UPDATE THIS PAGE MANUALLY! Your changes would be overwritten.

# Previous meetings

END

for f in `find ${DIR} -iname "meetingnote_*" -type f | sort -n`; do
    f=${f%.md}
    echo "[$(basename "$f")]($(basename "$f"))"; echo; 
done >> "${OUTFILE}"

