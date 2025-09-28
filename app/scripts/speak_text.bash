echo -n "引数でテキスト渡す" > /tmp/text.txt

curl -s \
    -X POST \
    "127.0.0.1:50021/audio_query?speaker=1"\
    --get --data-urlencode text@/tmp/text.txt \
    > /tmp/query.json

curl -s \
    -H "Content-Type: application/json" \
    -X POST \
    -d @/tmp/query.json \
    "127.0.0.1:50021/synthesis?speaker=1" \
    > /tmp/audio.wav

mpv /tmp/audio.wav