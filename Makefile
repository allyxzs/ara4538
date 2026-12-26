CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4538-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4538 demo
grafico:
	./bin/ara4538 grafico assets/grafico.svg
serve:
	./bin/ara4538 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4538 demo
	./bin/ara4538 grafico /tmp/ara4538-grafico.svg
	diff assets/grafico.svg /tmp/ara4538-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4538-bin
clean:
	rm -f bin/ara4538-bin
