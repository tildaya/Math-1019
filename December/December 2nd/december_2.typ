= Section 10.5 Eulerian and Hamiltonian Circuits and Paths

Visiting every part of a graph as irreduntantly as possible.

*Example*

A snowstorm is coming, can we plan a route for the plows to plow every road exactly once. (probably not)

(this is an edge problem)

\

If there are emergency shelters can we plan a route to make sure every shelter is properly supplied.

(this is a vertex problem)

\

*1st The easy situation.*

*Definition*

A Eulerian circuit is a simple circuit (No repeated edges) that uses every edge in a graph.

A Eulerian path is a simple path that uses every edge in the graph.

\

*A neccesary condition*

If we can draw an eulerian circuit, then when following that circuit, every vertex that is entered $k$ times, is also exited $k$ times. 

Since all edges are used in the circuit, such a vertex has a degree of $2k$

Thus every vertex has an even degree.

\

Surprisingly if the graph is connected, this is a sufficient condition as well.

*Algorithm*

- Start at any vertex,
- Build a path as long as possible,
- Without repeating edges

We're guaranteed to end where we started.

When we walk into a vertex, that has previously been visited $k$ times, we account for $2k$ (visits) $+ 1$ (new visits) edges, Since $2k + 1$ is not even, there must be a new edge to leave on.

\

If the path is not Eulerian, then some vertex along the way is unsaturated (not every edge is used)

Pick such vertex, and build another path from it using only previously unused edges.

Stitch the new path with the old, and repeat.

\

*Theorem *

A connected graph has an Eulerian circuit if and only if all of its vertices have even degree.

\

*Theorem*

A connected graph has an Eulerian path but no Eulerian circuit if and only if it has exactly two odd degree vertices, moreover any such path starts at 1 of the odd degree vertices and ends at the other.

\

*Definition*

A Hamiltonian circuit is a circuit that visits every vertex exactly once.

A Hamiltonian path, is a path that visits every vertex exactly once.

\

In small graphs, Hamiltonian circuits and paths can often be found by ad hoc methods, but there is no systematic approach.

Lots of edges help.

*Dirac*

If $G$ is simple with $n >= 3$ vertices, and $deg(v) >= n/2 forall r,$ then $G$ has a Hamiltonian circuit.

*Ore*

If $G$ is simple with $n >=3$ vertices and for all $u$ not adjacent to $v$ $deg(u) + deg(v) >= n$, then $G$ has a Hamiltonian circuit.

\

But also $C_n$ with only $n$ edges has a Hamiltonian circuit, so extra edges help but aren't neccesary.