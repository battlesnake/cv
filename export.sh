#!/bin/bash

set -euo pipefail

trap 'echo "Failed at $(caller) / ${LINENO}"' ERR

nopreview=1 ./build.sh

declare -r out="cv_$(date -uIsec)_$(git rev-parse HEAD).pdf"

mkdir -p docs/

cp build/cv.pdf "docs/$out"

ln -sf "$out" docs/cv.pdf

cat > docs/index.html <<EOF
<!doctype html>
<html>
	<head>
		<meta charset="utf-8">
		<title>Mark's CV - redirecting</title>
		<meta http-equiv="refresh" content="1;url=$out">
		<meta property="og:title" content="Mark K Cowan">
		<meta property="og:description" content="Mark's CV as of $(date -uIdate)">
		<meta property="og:image" content="me.jpg">
		<meta property="og:url" content="https://battlesnake.github.io/cv/">
		<meta property="og:type" content="article">
		<meta property="og:locale" content="en_GB" />
		<meta name="twitter:card" content="me.jpg">
		<link rel="icon" type="image/png" href="me.jpg">
		<link rel="apple-touch-icon" href="me.jpg">
		<link rel="shortcut icon" type="image/png" href="me.jpg">
		<script async src="https://www.googletagmanager.com/gtag/js?id=UA-41777558-1"></script>
		<script>
			window.dataLayer = window.dataLayer || [];
			function gtag(){dataLayer.push(arguments);}
			gtag('js', new Date());
			gtag('config', 'UA-41777558-1');
		</script>
	</head>
	<body>
		<h1><a href="$out">Redirecting...</a></h1>
	</body>
</html>
EOF
