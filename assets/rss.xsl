<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:atom="http://www.w3.org/2005/Atom"
    exclude-result-prefixes="atom">
  <xsl:output method="html" encoding="UTF-8" doctype-system="about:legacy-compat"/>
  <xsl:template match="/rss">
    <html lang="en">
      <head>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title><xsl:value-of select="channel/title"/> · RSS feed</title>
        <style>
          :root { color-scheme: light dark; }
          * { box-sizing: border-box; }
          body {
            margin: 0;
            background: #fff;
            color: #252a30;
            font: 1rem/1.7 -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
          }
          main { max-width: 46rem; margin: 0 auto; padding: 3rem 1.25rem; }
          a { color: #004276; text-underline-offset: 0.2em; }
          a:focus-visible { outline: 2px solid currentColor; outline-offset: 4px; }
          h1 { font-size: clamp(2rem, 6vw, 3rem); line-height: 1.15; margin: 2rem 0 1rem; }
          h2 { font-size: 1.3rem; line-height: 1.4; margin: 0 0 0.5rem; }
          p { margin: 0.5rem 0 1rem; }
          .subscribe { padding: 1.25rem; background: #f5f6f8; margin: 2rem 0; border-radius: 6px; }
          label { display: block; margin-bottom: 0.5rem; font-weight: 600; }
          input {
            width: 100%; min-width: 0; padding: 0.75rem;
            border: 1px solid #88929c; border-radius: 4px;
            font: 0.9rem/1.5 ui-monospace, Menlo, Consolas, monospace;
            color: inherit; background: #fff;
          }
          input:focus-visible { outline: 2px solid #004276; outline-offset: 2px; }
          article { padding: 1.5rem 0; border-top: 1px solid #d9dde1; }
          .date { font-size: 0.875rem; color: #5b6570; }
          @media (prefers-color-scheme: dark) {
            body { color: #e5e7eb; background: #121212; }
            a { color: #8bc7ff; }
            .subscribe { background: #202226; }
            input { background: #121212; }
            input:focus-visible { outline-color: #8bc7ff; }
            article { border-color: #393d42; }
            .date { color: #adb5bf; }
          }
        </style>
      </head>
      <body>
        <main>
          <a href="../index.html">James Ming Liang Ang</a>
          <h1>RSS feed</h1>
          <p><xsl:value-of select="channel/description"/></p>
          <div class="subscribe">
            <p>To subscribe, copy this address into your RSS reader. New posts will appear there automatically.</p>
            <label for="feed-address">Feed address</label>
            <input id="feed-address" type="url" readonly="readonly">
              <xsl:attribute name="value"><xsl:value-of select="channel/atom:link[@rel='self']/@href"/></xsl:attribute>
            </input>
          </div>
          <h2>Recent posts</h2>
          <xsl:for-each select="channel/item">
            <article>
              <h2><a href="{link}"><xsl:value-of select="title"/></a></h2>
              <p class="date"><xsl:value-of select="substring(pubDate, 6, 11)"/></p>
              <p><xsl:value-of select="description"/></p>
            </article>
          </xsl:for-each>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
