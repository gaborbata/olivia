#!/bin/sh

input=${1:-'input.mp4'}
ss=${2:-'00:00:00'}
to=${3:-'00:01:00'}
scale=${4:-'720'}
crf=${5:-'31'}

if [ "${TONEMAP:-false}" = "true" ]; then
  tonemap=",zscale=t=linear:npl=100,format=gbrpf32le,zscale=p=bt709,tonemap=hable:desat=0,zscale=t=bt709:m=bt709:r=tv,format=yuv420p"
else
  tonemap=""
fi

echo Convert video to webm...
echo convvideo.sh input ss to scale crf
echo convvideo.sh $input $ss $to $scale $crf
rm ffmpeg2pass*.log
ffmpeg -hide_banner -i "$input" -pass 1 -vcodec libvpx-vp9 -deadline good -cpu-used 0 -pix_fmt yuv420p -b:v 1080k -minrate 540k -maxrate 1566k -crf $crf -vf "scale=$scale:-2$tonemap" -ac 1 -acodec libopus -b:a 32k -sn -ss $ss -to $to "$input.hd.webm" && \
ffmpeg -hide_banner -i "$input" -pass 2 -y -vcodec libvpx-vp9 -deadline good -cpu-used 0 -pix_fmt yuv420p -b:v 1080k -minrate 540k -maxrate 1566k -crf $crf -vf "scale=$scale:-2$tonemap" -ac 1 -acodec libopus -b:a 32k -sn -ss $ss -to $to "$input.hd.webm" && \
rm ffmpeg2pass*.log
