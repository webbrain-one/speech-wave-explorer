.PHONY: default
default:
	docker build -t speech-wave-explorer .
	docker run -it speech-wave-explorer
