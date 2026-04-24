#!/bin/bash

path_to_files=$1;
path_to_output=$2;
full_path_to_files=$path_to_files
threads_count="${3:-4}";

transcode () {
    base_name=$(basename $1);
    file_name="${base_name%%.*}"
    ffmpeg -hwaccel cuda -i $1 -s 3840:2160 -c:v dnxhd -profile:v dnxhr_hq -c:a pcm_s16le $path_to_output/$file_name.mov
}

transcode_in_loop() {
    count=1
    for file in $full_path_to_files; do
        if (( $count == $1 )); then
            transcode $file
        fi

        count=$((count+1))
        if (( $count >  $threads_count )) then
            count=1
        fi
    done;
    echo THREAD $1 IS DONE
}

for i in $(seq 1 $threads_count);
do
    transcode_in_loop $i &
done