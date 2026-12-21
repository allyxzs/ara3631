CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3631-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3631 demo
grafico:
	./bin/ara3631 grafico assets/grafico.svg
serve:
	./bin/ara3631 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3631 demo
	./bin/ara3631 grafico /tmp/ara3631-grafico.svg
	diff assets/grafico.svg /tmp/ara3631-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3631-bin
clean:
	rm -f bin/ara3631-bin
