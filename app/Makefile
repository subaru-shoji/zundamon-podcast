.POSIX:

VOICEVOX_IMAGE ?= voicevox/voicevox_engine:nvidia-latest
VOICEVOX_CONTAINER ?= voicevox
VOICEVOX_HOST ?= 127.0.0.1
VOICEVOX_PORT ?= 50021
SPEAKER ?= 1
OUTPUT_DIR ?= app/output

.PHONY: agent voicevox-server voicevox-check speak-text generate-audio

agent:
	cat AGENTS.template.md character/zundamon.md use_case/gather_news_and_generate_podcast_text.md > AGENTS.md
	codex --search --dangerously-bypass-approvals-and-sandbox

voicevox-server:
	docker pull $(VOICEVOX_IMAGE)
	docker run -d --name $(VOICEVOX_CONTAINER) --rm --gpus all -p '$(VOICEVOX_HOST):$(VOICEVOX_PORT):50021' $(VOICEVOX_IMAGE)

voicevox-check:
	@curl -sf "http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)/version" >/dev/null && \
		echo "VOICEVOX server is reachable at http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)" || \
		{ echo "VOICEVOX server is not responding at http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)" >&2; exit 1; }

speak-text:
	@[ -n "$(TEXT)" ] || { echo "TEXT variable is required. Use: make $@ TEXT='こんにちは'" >&2; exit 1; }
	@tmp_dir=$$(mktemp -d); \
	tmp_text=$$tmp_dir/text.txt; \
	printf '%s' "$(TEXT)" > $$tmp_text; \
	curl -s -X POST "http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)/audio_query?speaker=$(SPEAKER)" --get --data-urlencode text@$$tmp_text > $$tmp_dir/query.json; \
	curl -s -H "Content-Type: application/json" -X POST -d @$$tmp_dir/query.json "http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)/synthesis?speaker=$(SPEAKER)" > $$tmp_dir/audio.wav; \
	mpv $$tmp_dir/audio.wav; \
	rm -rf $$tmp_dir

generate-audio:
	@[ -n "$(TEXT)" ] || { echo "TEXT variable is required. Use: make $@ TEXT='こんにちは'" >&2; exit 1; }
	@timestamp=$$(date +"%Y%m%d_%H%M%S"); \
	mkdir -p $(OUTPUT_DIR); \
	tmp_dir=$$(mktemp -d); \
	tmp_text=$$tmp_dir/text.txt; \
	printf '%s' "$(TEXT)" > $$tmp_text; \
	curl -s -X POST "http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)/audio_query?speaker=$(SPEAKER)" --get --data-urlencode text@$$tmp_text > $$tmp_dir/query.json; \
	curl -s -H "Content-Type: application/json" -X POST -d @$$tmp_dir/query.json "http://$(VOICEVOX_HOST):$(VOICEVOX_PORT)/synthesis?speaker=$(SPEAKER)" > $(OUTPUT_DIR)/$${timestamp}.wav; \
	rm -rf $$tmp_dir; \
	echo "Saved audio to $(OUTPUT_DIR)/$${timestamp}.wav"
