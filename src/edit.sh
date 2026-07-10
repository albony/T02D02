#!/bin/bash
dao1=$1
original_text=$2
new_text=$3
if [ $# -ne 3 ]
then
	echo "Error: 3 arguments are expected"
	exit 1 
fi

if [[ "$dao1" != "src/"* ]]
then 
	echo "Error: the path does not contain 'src/'"
	exit 1
fi

dao="${dao1#*/}"

if [ ! -f "$dao" ]
then 
	echo "Error: file $dao not found"
	exit 1
fi

sha=`shasum -a 256 $dao`
sed -i "s/$original_text/$new_text/g" $dao
size=`stat -c %s $dao`
time=`date -r $dao +"%Y-%m-%d %H:%M"`
sha=${sha%" *"*}
echo "$dao1 - $size - $time - $sha - sha256" >> files.log
