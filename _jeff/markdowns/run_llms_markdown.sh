#!/usr/bin/env bash

mkdir -p docs

uv run python llms_markdown_downloader.py https://bun.com/llms.txt 
uv run python llms_markdown_downloader.py https://nodejs.org/llms.txt
uv run python llms_markdown_downloader.py https://svelte.dev/llms.txt
uv run python llms_markdown_downloader.py https://docs.daily.co/llms.txt
uv run python llms_markdown_downloader.py https://docs.turso.tech/llms.txt
uv run python llms_markdown_downloader.py https://pydantic.dev/docs/validation/latest/llms.txt
uv run python llms_markdown_downloader.py https://docs.docker.com/reference/dockerfile.md

mv docs/bun.com  docs/bun
mv docs/docs.daily.co  docs/daily
mv docs/docs.docker.com  docs/docker
mv docs/docs.turso.tech  docs/turso
mv docs/nodejs.org  docs/nodejs
mv docs/pydantic.dev  docs/pydantic
mv docs/svelte.dev  docs/svelte
