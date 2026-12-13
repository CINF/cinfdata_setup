#!/bin/bash
# Script used to delete symlinks in chamber folders
for dir in ./*/; do
    if [[ $dir = "./figures/" ]]; then
	continue
    fi
    cd $dir
    echo "Removing symlinks from: "`pwd`
    for file in ./*; do
	# Delete all symlinks
	if [[ -L $file ]]; then
	    rm -f $file
	    echo "Deleted $file..."
	fi
    done
    cd ..
done
