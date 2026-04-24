This is a bash script to make async transcoding using ffmpeg. I created this script to transcode my gopro videos to import them into davinci resolve.

Usage example:
```
./transcode.sh '/videos/*.MP4' /videos/transcode
```
By default script uses 4 threads but you can provide the amount of threads in the end:
```
./transcode.sh '/videos/*.MP4' /videos/transcode 6
```
