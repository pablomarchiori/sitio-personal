export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (url.pathname !== "/api/views") {
      return new Response("Not found", { status: 404 });
    }

    const headers = {
      "Cache-Control": "no-store"
    };

    // Consultar varias publicaciones sin sumar lecturas.
    if (request.method === "GET" && url.searchParams.has("paths")) {
      const requested = url.searchParams.getAll("paths");

      if (
        requested.length > 50 ||
        requested.some(path => !path.startsWith("/") || path.length > 1024)
      ) {
        return Response.json({ error: "Rutas inválidas" }, { status: 400, headers });
      }

      const paths = [...new Set(requested)];
      const placeholders = paths.map(() => "?").join(",");
      const { results } = await env.DB
        .prepare(`SELECT path, views FROM page_views WHERE path IN (${placeholders})`)
        .bind(...paths)
        .all();

      const counts = Object.fromEntries(paths.map(path => [path, 0]));

      for (const row of results) {
        counts[row.path] = Number(row.views);
      }

      return Response.json({ counts }, { headers });
    }

    const path = url.searchParams.get("path");

    if (!path || !path.startsWith("/")) {
      return Response.json(
        { error: "Ruta inválida" },
        { status: 400 }
      );
    }

    // Consultar sin sumar
    if (request.method === "GET") {
      const row = await env.DB
        .prepare("SELECT views FROM page_views WHERE path = ?1")
        .bind(path)
        .first();

      return Response.json(
        { views: Number(row?.views ?? 0) },
        { headers }
      );
    }

    // Sumar una lectura
    if (request.method === "POST") {
      const row = await env.DB
        .prepare(`
          INSERT INTO page_views (path, views)
          VALUES (?1, 1)
          ON CONFLICT(path)
          DO UPDATE SET views = views + 1
          RETURNING views
        `)
        .bind(path)
        .first();

      return Response.json(
        { views: Number(row.views) },
        { headers }
      );
    }

    return new Response("Method not allowed", {
      status: 405
    });
  }
};
