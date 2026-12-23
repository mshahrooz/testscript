#!/usr/bin/env bash
# Choice Concrete Ltd. — Vercel build
# Copies the static site into dist/ and fetches job photos into dist/assets/.
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/assets

cp index.html services.html about.html gallery.html reviews.html contact.html style.css script.js dist/

# Job photos (stable OSS-hosted URLs; downloaded at deploy time so the repo stays text-only)
fetch() { # name url
  local out="dist/assets/$1"
  if [ ! -s "$out" ]; then
    curl -fsSL --retry 3 --retry-delay 2 -m 120 -o "$out" "$2"
  fi
  echo "fetched $1 ($(wc -c < "$out") bytes)"
}

fetch hero.jpg      "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/b396ab7053c5.jpg"
fetch driveway.jpg  "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/2448c5fe0370.jpg"
fetch patio.jpg     "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/913a564a6f9e.jpg"
fetch finishing.jpg "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/514c5d4cd82d.jpeg"
fetch pour.jpg      "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/18ebb92fcd34.jpg"
fetch process.jpg   "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/e1568a7b63e0.jpg"
fetch block.jpg     "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/5df1ae979eed.jpg"
fetch retaining.jpg "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/910a4c17df26.jpg"
fetch wall2.jpg     "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/e886367002d2.jpg"
fetch wall3.jpg     "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/07ad9bb61633.jpeg"
fetch walkway.jpg   "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/beddb92d173f.jpg"
fetch slab.jpg     "https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/37a1a92f4fb7.jpg"

echo "build complete: $(ls dist | tr '\n' ' ')"
