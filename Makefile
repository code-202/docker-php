VERSION=8.5

build:
	docker build -t code202/php:$(VERSION) php

build-console:
	docker build -t code202/php-console:$(VERSION) console

build-fpm:
	docker build -t code202/php-fpm:$(VERSION) fpm

build-franken:
	docker build -t code202/php-franken:$(VERSION) franken
