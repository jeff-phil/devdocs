import argparse
import re
import time
import urllib.request
from pathlib import Path
from urllib.parse import urljoin, urlparse

HEADERS = {
    "User-Agent": "Mozilla/5.0 (compatible; DocMirror/1.0)",
    "Accept": "text/markdown, text/plain, */*",
}
LINK_RE = re.compile(r"\[([^\]]+)\]\(([^)\s]+)\)")


def fetch(url: str) -> str:
    req = urllib.request.Request(url, headers=HEADERS)
    with urllib.request.urlopen(req, timeout=20) as resp:
        return resp.read().decode("utf-8")


def get_base_prefix(start_url: str) -> str:
    path = urlparse(start_url).path
    if not path or path.endswith("/"):
        return path or "/"
    return path.rsplit("/", 1)[0] + "/"


def normalize_url(url: str, allowed_host: str, base_prefix: str) -> str:
    clean = url.split("#")[0].split("?")[0].rstrip("/")
    parsed = urlparse(clean)
    if parsed.netloc != allowed_host:
        return ""

    path = parsed.path or "/"
    # Enforce that the URL stays inside the starting URL's directory subtree
    if not (path == base_prefix.rstrip("/") or path.startswith(base_prefix)):
        return ""

    if path == base_prefix.rstrip("/"):
        return f"{parsed.scheme}://{parsed.netloc}{base_prefix}index.md"
    if not path.endswith((".md", ".txt")):
        return f"{clean}.md"
    return clean


def rewrite_external_links(content: str, page_url: str, allowed_host: str, base_prefix: str) -> str:
    def replacer(match: re.Match) -> str:
        label, raw_link = match.group(1), match.group(2)
        if raw_link.startswith("#"):
            return match.group(0)

        resolved = urljoin(page_url, raw_link)
        parsed = urlparse(resolved)

        # If it's on the same host but outside our base_prefix, keep the full original URL
        if parsed.netloc == allowed_host and not parsed.path.startswith(base_prefix):
            return f"[{label}]({resolved})"
        return match.group(0)

    return LINK_RE.sub(replacer, content)


def crawl(
    raw_url: str,
    allowed_host: str,
    base_prefix: str,
    out_dir: Path,
    visited: set[str],
    delay: float,
    force: bool,
):
    url = normalize_url(raw_url, allowed_host, base_prefix)
    if not url or url in visited:
        return
    visited.add(url)

    rel_path = urlparse(url).path.lstrip("/")
    dest = out_dir / rel_path

    if dest.exists() and not force:
        content = dest.read_text(encoding="utf-8")
        print(f"CACHED: {dest}")
    else:
        try:
            raw_content = fetch(url)
        except Exception as e:
            print(f"SKIP ({url}): {e}")
            return

        content = rewrite_external_links(raw_content, url, allowed_host, base_prefix)
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(content, encoding="utf-8")
        print(f"SAVED: {dest}")
        time.sleep(delay)

    for _, link in LINK_RE.findall(content):
        next_url = urljoin(url, link)
        crawl(next_url, allowed_host, base_prefix, out_dir, visited, delay, force)


def main():
    parser = argparse.ArgumentParser(description="Recursively mirror Markdown docs from an llms.txt URL.")
    parser.add_argument("url", help="Starting URL (e.g., https://svelte.dev/llms.txt)")
    parser.add_argument("-o", "--out", help="Output directory (defaults to ./<hostname>)")
    parser.add_argument("--delay", type=float, default=0.15, help="Delay between requests in seconds (default: 0.15)")
    parser.add_argument("--force", action="store_true", help="Re-download files even if they already exist locally")
    args = parser.parse_args()

    parsed_start = urlparse(args.url)
    allowed_host = parsed_start.netloc
    if not allowed_host:
        parser.error("Please provide a valid URL including scheme (e.g., https://...)")

    base_prefix = get_base_prefix(args.url)
    out_dir = Path(args.out) if args.out else Path(f"./docs/{allowed_host}")
    visited: set[str] = set()

    print(f"Scoping downloads to: {parsed_start.scheme}://{allowed_host}{base_prefix}")
    crawl(args.url, allowed_host, base_prefix, out_dir, visited, args.delay, args.force)


if __name__ == "__main__":
    main()
    
