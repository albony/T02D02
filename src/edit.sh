#!/bin/bash
dao=$1
original_text=$2
new_text=$3
if [ $# -ne 3 ]
then
	echo "Error: 3 arguments are expected"
	exit 1 
fi

if [ ! -f "$dao" ]
then 
	echo "Error: file $dao not found"
	exit 1
fi

sed -i "s/$original_text/$new_text/g" $dao
size=`stat -c %s $dao`
time=`date -r $dao +"%Y-%m-%d %H:%M:%S"`
sha=`shasum -a 256 $dao`
sha=${sha%" *"*}
echo "$dao - $size - $time - $sha - sha256" >> files.log
