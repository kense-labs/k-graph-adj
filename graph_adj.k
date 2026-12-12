namespace graph_adj;

import std;

struct Graph { n: i64, edges: bool[64][64] = [[false; 64]; 64] }
fn add_edge(g: Graph&, a: i64, b: i64) -> bool {
    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b >= g.n || g.edges[a][b] { return false; }
    g.edges[a][b] = true; return true;
}

fn remove(g: Graph&, a: i64, b: i64) -> bool {
    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b >= g.n || !g.edges[a][b] { return false; }
    g.edges[a][b] = false; return true;
}
fn reachable(g: Graph&, src: i64, dst: i64) -> bool {
    if g.n > 64 || src < 0 || src >= g.n || dst < 0 || dst >= g.n { return false; }
    var q: i64[64] = [0; 64]; var seen: bool[64] = [false; 64]; var n = 1; var j = 0; q[0] = src; seen[src] = true;
    while j < n { let a = q[j]; j += 1; if a == dst { return true; }
        for b in g.n { if g.edges[a][b] && !seen[b] { seen[b] = true; q[n] = b; n += 1; } } } return false;
}
