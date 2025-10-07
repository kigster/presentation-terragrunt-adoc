# vim: ft=make
# vim: tabstop=8
# vim: shiftwidth=8
# vim: noexpandtab

# grep '^[a-z\-]*:' Makefile | cut -d: -f 1 | tr '\n' ' '
.PHONY:	 help  shellcheck shdoc

white           := \033[0;30m
red             := \033[0;31m
yellow          := \033[0;33m
purple          := \033[0;35m
blue            := \033[0;32m
clear           := \033[0m


bg_red		:= \033[7;31m
bg_blue         := \033[7;32m
bg_purple       := \033[7;35m

RUBY_VERSION    := $(cat .ruby-version)
NODE_VERSION    := $(cat .nvmrc | tr -d 'v')
OS	 	:= $(shell uname -s | tr '[:upper:]' '[:lower:]')

# see: https://stackoverflow.com/questions/18136918/how-to-get-current-relative-directory-of-your-makefile/18137056#18137056
SCREEN_WIDTH	:= 100
MAKEFILE_PATH 	:= $(abspath $(lastword $(MAKEFILE_LIST)))
CURRENT_DIR 	:= $(notdir $(patsubst %/,%,$(dir $(MAKEFILE_PATH))))

slides:		setup ## Generates slides
		bundle exec asciidoctor-revealjs --template-dir asciidoctor-reveal.js/templates presentation.adoc 
		[[ -f presentation.html ]] && open presentation.html

help:	   	## Prints help message auto-generated from the comments.
		@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

setup:      	## Install dependencies
		brew bundle --no-upgrade
	 	bundle check || bundle -j 4
		bash -c "[[ -d asciidoctor-reveal.js ]] || git clone git@github.com:asciidoctor/asciidoctor-reveal.js.git"
		bash -c "[[ -d reveal.js ]] || git clone -b 4.5.0 --depth 1 https://github.com/hakimel/reveal.js.git"

png2jpg: 	## Convert any PNGs in the assets/img into JPGs
		bash -c "cd ./assets/img && ./png2jpg"

clean: 		## Clean up generated resources
		rm -f presentation.html


