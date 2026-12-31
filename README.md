# Lean-verified results

Small open conjectures, mostly observations that OEIS entries list as empirical ("Empirically …"
or "It appears that …"), settled for all n and checked by the Lean 4 proof assistant with
Mathlib. A result is listed here only when Lean accepts the whole proof.

**Choosing open problems to work on?** Every result below is also listed in
[`results.json`](results.json), so that people and automated tools can skip problems that are
already settled. The same list is on the website: <https://MahirApi.github.io/lean-verified-results/>.

## Results

| Source | Observation (quoted from the source) | Result | Proof |
| :--- | :--- | :--- | :--- |
| [A347095](https://oeis.org/A347095) | "Apparently, A030059 gives the positions of all zeros." | Proved | [proofs/A347095.md](proofs/A347095.md) |
| [A319478](https://oeis.org/A319478) | "Apparently, a(n) is also the least base b > 1 where the square of the digital sum of n equals the digital sum of the square of n." | Proved | [proofs/A319478.md](proofs/A319478.md) |
| [A347091](https://oeis.org/A347091) | "Apparently, A030059 gives the positions of all zeros." | Proved | [proofs/A347091.md](proofs/A347091.md) |
| [A293390](https://oeis.org/A293390) | "Apparently, a(n) = A000120(n) iff n = 0 or n belongs to A100290." | Proved | [proofs/A293390.md](proofs/A293390.md) |
| [A391734](https://oeis.org/A391734) | "Apparently, for n >= 3, a(n) = A245458(n) - 2." | Proved | [proofs/A391734.md](proofs/A391734.md) |
| [A393124](https://oeis.org/A393124) | "Note that if palindromes are allowed then the sequence appears to be the same as A048268 except for the first term, which would equal 47 instead of 6643." | Proved | [proofs/A393124.md](proofs/A393124.md) |
| [A266620](https://oeis.org/A266620) | "It appears that a(n) = A151800(n) with the exception of n = 3." | Proved | [proofs/A266620.md](proofs/A266620.md) |

## Checking the proofs yourself

You need [Lean 4](https://lean-lang.org/install/) (elan). Then run, in this folder:

```sh
lake exe cache get        # download the prebuilt Mathlib (several GB)
lake build                # check every proof
lake env lean Verify.lean # restate each claim and list the axioms it uses
```

`lake build` must finish without errors. `Verify.lean` restates each claim exactly as defined in
its `Statement.lean` file and prints the axioms each proof uses. The only axioms should be
`propext`, `Classical.choice` and `Quot.sound`, the standard axioms of Lean and Mathlib. There
must be no `sorryAx`, which would mark an unfinished proof. The project uses Lean and Mathlib
`v4.38.0-rc2`.

## Layout

For each problem, `MathsFactory/<Name>/` contains `Statement.lean` (the claim `Claim`, defined
directly from the source's wording, with small `example`s checking the definitions) and
`Proof.lean` (`theorem proof : Claim`, sometimes with helper files). `proofs/<name>.md` is the
proof written out in ordinary mathematical language.

## How these proofs were made

The proofs were found with AI assistance in [Maths Factory](https://github.com/yigitefeoktar/maths-factory),
a shared research setup that targets little-known open problems. Each formal statement was written by a model from one company and checked against
the source by a model from another, before any proof was accepted. A result counts as settled
only because Lean checks every step of the proof.

Maintained by Mahir Aras Köse.

## License and citation

The Lean files and documents are released under the [Apache License 2.0](LICENSE), the same
license as Mathlib. To refer to these results, use the citation details in
[`CITATION.cff`](CITATION.cff).
