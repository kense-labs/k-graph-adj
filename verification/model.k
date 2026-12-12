import std;
import graph_adj from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 36 { let a = i / 6 - 1; let b = i % 6 - 1; var g = graph_adj::Graph { 4, .. }; let ok = graph_adj::add_edge(g, a, b);
        law(i, a >= 0 && a < 4 && b >= 0 && b < 4, ok, !graph_adj::add_edge(g, a, b) && graph_adj::remove(g, a, b) == ok && !graph_adj::remove(g, a, b)); }
}
