= Recap

In a tree, there is exactly one path between any pair of vertices.

Goal: 

Show that in a tree with $n$ vertices, there must be exactly $n - 1$ edges.

We'll approach this using structural induction.

At least two different recursive structures are available.

\

1. Decorate a tree, and turn it into a rooted tree, then apply root deletion.

2. Or use leaf deletion

*Definition*

A vertex in a tree is called a leaf, if it has degree 1.

If the tree is a path, then it has exactly 2 leaves.

\

Any finite graph must have a longest simple path.

We can always ask, why can't we do any better?

\

*Obstacle 1*

The end vertices of the path have degree 1, so the path can't be extended.

*Obstacle 2*

One of the end vertices of the path, has degree > 1, but it's neighbours all already occur on the path.

This cannot occur in trees.

\

In a non-tree, obstacle 2 is fine.

\

*Lemma*

In a tree with at least one edge, the longest path has at least 2 vertices and its ends are leaves.

\

*Another Lemma*

A leaf is never on the unique path between two vertices unless one of those vertices is the leaf.

\

*Theorem*

In a tree, with $n$ vertices (when $n >= 2$), we can find a leaf and delete it. What is left is a tree with exactly $n - 1$ vertices. Moreover, leaf deletion destroys exactly one edge.

\
\

*Theorem 2*
 
Every tree with $n$ vertices has $n - 1$ edges.

*Proof (via leaf deletion)* 

Define $P(k)$ "by every tree with $k$ vertices, has $k - 1$ edges."


Base case: If $k = 1$, then there is only one simple graph possible. The graph with 1 vertex has no edges, so $P(1)$ is true

Inductive Assumption:


Assume $P(k)$ for some $k >= 1$

Inductive Step:

We must show $P(k + 1)$

\

Let $T$ be any tree with $k + 1$ vertices

$T$ must have a leaf

Deleting that leaf, results in a new $T'$ with $k$ vertices

Since $T'$ has $k$ vertices, and every tree with $k$ vertices, has $k - 1$ edges, $T'$ has $k - 1$ edges.

\

Since $T$ has exactly one more edge than $T'$, $T$ has $(k - 1) + 1$ edges.

This means $T$ has one more vertex than edge.

Since $T$ was generic, every tree with $k + 1$ vertices has $k$ edges.

Inductive Conclusion:

We've shown $P(k) -> P(k + 1)$

so by induction $forall n >= 1 P(n)$

\

*Proof 2 (by root deletion)*

Every rooted tree with $n$ vertices, has $n - 1$ edges

We'll Apply structural induction.

\

If $T$ is a tree, then we can decorate $T$ to form a rooted tree. The process of decorating  does not add any vertices or edges.

Base Case:

If $T$ has consists of a single vertex, then it has no edges, and the claim is true.

Recursive Case:

Otherwise $T$ is obtained by attaching a new root to each of $k$ rooted trees, $T_1, T_2, ... T_k$

Each of which is obtained using fewer instances of the recursive step than $T$.

So $T_1, T_2, ..., T_k$ have $n_1, n_2, n_3 ..., n_k$ vertices, and thus

$n_1 - 1, n_2 - 1, n_2 - 1, ..., n_k - 1$ edges (by induction)

But this means $T$ has $n_1 + n_2 + n_3 + ... n_k + 1$ vertices

- +1 is the root

And $(n_1 - 1) + (n_2 - 1) + ... (n_k - 1) + k$ edges

- $k$ is the edges incident with root

$= n_1 + n_2 + ... n_k = n - 1$

\

*Cool interplay*

Can a tree have 
- 1 degree 4 vertex
- 4 degree 3 vertices
- 8 degree 1 vertices
- no other vertices?

Such a tree must have

$1 + 4 + 8 = 13$ vertices

and thus 

$13 - 1 = 12$ edges

so it is only possible if

$sum_(v in V) deg(v) = 2 * 12$

but $1 * 4 + 4 * 3 + 8 * 1 = 24$

so this approach is possible.
