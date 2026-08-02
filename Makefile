.PHONY: server build symlink

# 本地预览 exampleSite
symlink:
	mkdir -p exampleSite/themes
	ln -sfn "$(CURDIR)" exampleSite/themes/xiaowenyf

server: symlink
	cd exampleSite && hugo server -D --bind 0.0.0.0 --port 1313

build: symlink
	cd exampleSite && hugo --minify

# 主题本身无内容站时的快速检查
check: symlink
	cd exampleSite && hugo --gc --minify
