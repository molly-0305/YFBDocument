import { defineConfig, type Plugin } from 'vite';
import react from '@vitejs/plugin-react';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const rootDir = path.dirname(fileURLToPath(import.meta.url));

/** Chrome 常请求站点根路径 /favicon.ico；把请求转到 public 里的图标 */
function rootFaviconPlugin(): Plugin {
  const send = (res: import('http').ServerResponse, file: string, type: string) => {
    if (!fs.existsSync(file)) {
      res.statusCode = 404;
      res.end('Not found');
      return;
    }
    res.statusCode = 200;
    res.setHeader('Content-Type', type);
    res.setHeader('Cache-Control', 'no-cache');
    fs.createReadStream(file).pipe(res);
  };

  return {
    name: 'root-favicon',
    configureServer(server) {
      server.middlewares.use((req, res, next) => {
        const url = req.url?.split('?')[0] || '';
        const pub = path.resolve(rootDir, 'public');
        if (url === '/favicon.ico' || url === '/YFBDocument/favicon.ico') {
          return send(res, path.join(pub, 'favicon.ico'), 'image/x-icon');
        }
        if (url === '/favicon.png' || url === '/YFBDocument/favicon.png') {
          return send(res, path.join(pub, 'favicon.png'), 'image/png');
        }
        if (url === '/favicon.svg' || url === '/YFBDocument/favicon.svg') {
          return send(res, path.join(pub, 'favicon.svg'), 'image/svg+xml');
        }
        next();
      });
    },
    configurePreviewServer(server) {
      server.middlewares.use((req, res, next) => {
        const url = req.url?.split('?')[0] || '';
        const dist = path.resolve(rootDir, 'dist');
        if (url === '/favicon.ico' || url === '/YFBDocument/favicon.ico') {
          return send(res, path.join(dist, 'favicon.ico'), 'image/x-icon');
        }
        next();
      });
    },
  };
}

function mimeOf(file: string): string {
  switch (path.extname(file).toLowerCase()) {
    case '.png':
      return 'image/png';
    case '.jpg':
    case '.jpeg':
      return 'image/jpeg';
    case '.gif':
      return 'image/gif';
    case '.webp':
      return 'image/webp';
    case '.svg':
      return 'image/svg+xml';
    case '.ico':
      return 'image/x-icon';
    case '.bmp':
      return 'image/bmp';
    default:
      return 'application/octet-stream';
  }
}

/**
 * 开发态像 Docusaurus 一样：图片直接读 static/img，改完浏览器马上更新。
 * （正式构建仍由 migrate 拷到 public/content/assets）
 */
function staticImgDevPlugin(): Plugin {
  const staticImg = path.resolve(rootDir, 'static', 'img');
  const staticVedio = path.resolve(rootDir, 'static', 'vedio');
  const publicAssets = path.resolve(rootDir, 'public', 'content', 'assets');

  function resolveFile(urlPath: string): string | null {
    let p = decodeURIComponent(urlPath.split('?')[0] || '');
    if (p.startsWith('/YFBDocument/')) p = p.slice('/YFBDocument'.length);
    if (!p.startsWith('/content/assets/')) return null;
    const under = p.slice('/content/assets/'.length);
    if (!under || under.includes('..')) return null;

    const candidates: string[] = [];
    if (under.startsWith('img/')) {
      candidates.push(path.join(staticImg, under.slice(4)));
    } else if (under.startsWith('vedio/')) {
      candidates.push(path.join(staticVedio, under.slice(6)));
    }
    candidates.push(path.join(publicAssets, under));

    for (const file of candidates) {
      try {
        if (fs.existsSync(file) && fs.statSync(file).isFile()) return file;
      } catch {
        /* ignore */
      }
    }
    return null;
  }

  return {
    name: 'static-img-dev',
    configureServer(server) {
      // 1) 请求图片时优先从 static/img 读盘（不依赖 public 副本）
      server.middlewares.use((req, res, next) => {
        const url = req.url || '';
        if (!url.includes('/content/assets/')) return next();
        const file = resolveFile(url);
        if (!file) return next();
        res.statusCode = 200;
        res.setHeader('Content-Type', mimeOf(file));
        res.setHeader('Cache-Control', 'no-store');
        fs.createReadStream(file).pipe(res);
      });

      // 2) 监听 static/img，变更后通知页面刷新图片
      const watchers: fs.FSWatcher[] = [];
      let timer: NodeJS.Timeout | null = null;
      const notify = () => {
        if (timer) clearTimeout(timer);
        timer = setTimeout(() => {
          const t = Date.now();
          console.log(`[static-img-dev] image changed → refresh (${t})`);
          server.ws.send({
            type: 'custom',
            event: 'assets:update',
            data: { t },
          });
        }, 100);
      };

      for (const dir of [staticImg, staticVedio]) {
        if (!fs.existsSync(dir)) continue;
        try {
          const w = fs.watch(dir, { recursive: true }, notify);
          watchers.push(w);
          console.log(
            `[static-img-dev] watching ${path.relative(rootDir, dir)}`
          );
        } catch (err) {
          console.warn('[static-img-dev] watch failed:', err);
        }
      }

      server.httpServer?.once('close', () => {
        if (timer) clearTimeout(timer);
        for (const w of watchers) w.close();
      });
    },
  };
}

export default defineConfig({
  plugins: [react(), rootFaviconPlugin(), staticImgDevPlugin()],
  base: '/YFBDocument/',
  server: {
    host: true,
    port: 3001,
    strictPort: true,
    headers: {
      'Cache-Control': 'no-store',
    },
  },
  preview: {
    host: true,
    port: 3001,
    strictPort: true,
  },
});
