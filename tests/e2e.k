import std;
import graph_adj from "..";

fn main() {
    var g = graph_adj::Graph { 4, .. }; graph_adj::add_edge(g, 0, 1); graph_adj::add_edge(g, 1, 2); graph_adj::add_edge(g, 2, 0);
    assert(graph_adj::reachable(g, 0, 2) && !graph_adj::reachable(g, 0, 3) && graph_adj::remove(g, 1, 2) && !graph_adj::reachable(g, 0, 2));
    print("E2E OK");
}
