#!/bin/bash

DIR=$(dirname "$0")
OUTFILE=${DIR}/index.md
#REALDIR=`cd "${DIR}"; pwd`

cat >"${OUTFILE}" <<END
# Meeting notes for prplMesh

These are the combined meeting notes for prplMesh, including from the daily standups.
To add a note, please add a new page under the appropriate directory in meeting notes,
then run the command \`sh $0\` to  update the index page.

NOTE: DO NOT UPDATE THIS PAGE MANUALLY! Your changes would be overwritten.

# Previous meetings

END

for dir in "`find \"${DIR}\" -mindepth 1 -maxdepth 1 -type d`"; do
    echo "## ${dir}"
    for f in "${dir}"/*; do 
        echo "[$(basename "$f")]($(basename "$dir")/$(basename "$f"))"; echo; 
    done
done >> "${OUTFILE}"

