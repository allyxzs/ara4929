CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4929-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4929 demo
grafico:
	./bin/ara4929 grafico assets/grafico.svg
serve:
	./bin/ara4929 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4929 demo
	./bin/ara4929 grafico /tmp/ara4929-grafico.svg
	diff assets/grafico.svg /tmp/ara4929-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4929-bin
clean:
	rm -f bin/ara4929-bin
