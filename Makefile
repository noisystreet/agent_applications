# Minimal makefile for Sphinx documentation
#

# You can set these variables from the command line, and also
# from the environment for the first two.
SPHINXOPTS    ?=
SPHINXBUILD   ?= python3 -m sphinx
SOURCEDIR     = source
BUILDDIR      = _build
PORT          ?= 8000

# Put it first so that "make" without argument is like "make html".
.DEFAULT_GOAL := html

help:
	@$(SPHINXBUILD) -M help "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

.PHONY: help Makefile clean precommit check serve links glossary

# Catch-all target: route all unknown targets to Sphinx using the new
# "make mode" option.
%: Makefile
	@$(SPHINXBUILD) -M $@ "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

# RST 语法与内联标记检查（警告不阻塞构建）
precommit:
	@bash scripts/check-rst.sh

# 完整检查：RST + CJK 间距 + 术语表
check: precommit
	@python3 scripts/check-cjk-spacing.py
	@python3 scripts/validate-glossary.py || true

# 外部链接检查
links:
	@bash scripts/check-links.sh --warn

# 术语表覆盖率检查
glossary:
	@python3 scripts/validate-glossary.py

# html 构建前自动运行 precommit 检查（警告不阻塞构建）
html: Makefile
	@$(MAKE) precommit 2>/dev/null; true
	@$(SPHINXBUILD) -M html "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

# 本地预览服务器
serve: html
	@echo "Open http://localhost:$(PORT)/ in your browser"
	@cd $(BUILDDIR)/html && python3 -m http.server $(PORT)

# 增强 clean
clean:
	rm -rf $(BUILDDIR)
