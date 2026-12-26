# Computational Mathematics — Nonlinear Solvers, Conditioning & ODE BVPs

Two computational projects for **Matemática Computacional** (*Computational Mathematics*), 2nd Year · Semester 2 (2025/2026), BSc in Applied Mathematics and Computation (LMAC), Instituto Superior Técnico (IST), University of Lisbon.  
**Project grade: 18.7 / 20** *(Final course grade: 16 / 20 · 6 ECTS).*

> **Reports:** `report/project1.pdf` and `report/project2.pdf` are written in Portuguese; methods and results are summarized below in English.

## Course Context
Core LMAC scientific computing course bridging numerical analysis theory, MATLAB implementation, convergence/conditioning experiments, and formal technical reporting in LaTeX.

## Project 1 — Root-Finding, Quasi-Newton Optimization & Spectral Conditioning
1. **1D Nonlinear Equations ($g(x) = x^4/10 + \sin(4x)$):**
   - Verified all 4 fixed points ($-0.6152, 0.0000, 0.6222, 1.7886$) are repulsive ($|g'(z)| > 1$).
   - Proved local convergence ($\Psi(z)=z$, $\Psi'(z)=0$) and benchmarked classical Newton, stationary Newton (fixed $f'(x_0)$), and derivative-free **Steffensen acceleration** at $z_1 \approx -0.61517266$ ($x_0 = -0.7$, $\text{tol} < 10^{-15}$):
     - Classical Newton: $p \approx 1.9939$, $K_p \approx 1.1768$ (4 iterations)
     - Stationary Newton: $p \approx 1.0000$, $K_p \approx 0.1436$ (~17 iterations)
     - Steffensen: $p \approx 1.9713$, $K_p \approx 2.8756$ (6 iterations)
2. **2D Optimization (Himmelblau Function):**
   - Implemented analytical-Hessian Newton's method (`implementacao_metodo_newton`, `classificacao_extremos` via trace/determinant) to locate all **9 stationary points** (4 local minima, 1 local max, 4 saddle points).
   - Implemented a **quasi-Newton / secant update** (`Algoritmo_1` via `linsolve`), verifying superlinear convergence ($p \in (1.5, 2)$), Hessian convergence ($\|A_k - H_f(x^*)\| \sim 10^{-3}$), Dennis–Moré ratio ($6.91 \times 10^{-4}$), and asymptotic step ratio ($0.999991$). Compared against a 2D fixed-point iteration (`metodo_PF`, linear rate $\approx 0.3945$).
3. **Polynomial Root Conditioning (Wilkinson vs. Leslie Matrix):**
   - Derived $\kappa_\Phi(a_i) = \frac{|a_i|\,|\Phi(z_j)|^{i-1}}{|p'(z_j)|}$ and contrasted degree-20 **Wilkinson's polynomial** (perturbation $-2^{-23}x^{19}$ → **43.94%** max relative root error at $x=16$) against a $10 \times 10$ **Leslie population matrix** (characteristic polynomial proved by induction; dominant eigenvalue `1.021751560155813` via `roots` vs. `1.021751560155810` via `eig`, relative error $3.04 \times 10^{-13}\%$; perturbation threshold $\epsilon = 0.0710$ in $c_7$ with $\kappa_\Phi(c_7) = 0.2217$).

## Project 2 — Boundary Value Problems (BVPs) for 2nd-Order ODEs
Solved $y''(x) + q(x)y(x) - r(x) = 0$ on $[0, 1]$ and general $[t_0, t_1]$ using three approaches:

- **Method 1 — Ritz Variational Method** (`sistema`, `constante`, `coef2pol`, and general-BC `sistema3`, `constante3`, `coef2pol3`) using polynomial basis $v_k(x) = (x - t_0)^{k+1}(t_1 - x)$.
- **Method 2 — Galerkin Weighted Residuals** (`sistema2`, `constante2`). Proved algebraic equivalence with Ritz via integration by parts; highlighted Hilbert-like ill-conditioning ($\text{cond}(A) \approx 3.670 \times 10^3$ at $n=3$ on $[0,1]$).
- **Method 3 — Linear Shooting with 3rd-Order Runge–Kutta** (`F1`, `Runge_Kutta`, `Metodo_do_tiro`, `Metodo_do_tiro_modificado`), verifying RK3 Butcher tableau order conditions:
  - Smooth $q, r$: empirical order **$p \approx 2.985$** ($E_{0.2} = 6.75 \times 10^{-5} \to E_{0.025} = 1.43 \times 10^{-7}$).
  - Discontinuous $r$ at $x = 0.5$: order degraded to **$p \approx 0.989$** (linear).
  - **Runtime (`timeit`):** Method 3 ran **~34–62× faster** at the finest benchmark ($3.49 \times 10^{-5}\text{ s}$ vs. $2.15 \times 10^{-3}\text{ s}$ Ritz and $1.19 \times 10^{-3}\text{ s}$ Galerkin).
- **Elastic Bar Application** ($q(x) = -1 + 0.5\sin(20x)$, $r(x) = 1 + 30(1-x)^2$, $y(0)=0, y(1)=0.5$): Ritz ($n=15$) gave max displacement **1.032873** at $x = 0.3373$ ($L_2 = 7.12 \times 10^{-6}$); Shooting + RK3 ($h = 0.0005$) gave **1.0329** at $x = 0.3370$ ($L_2 = 2.98 \times 10^{-11}$).

## How to Run
1. Requires **MATLAB** `[version]`.
2. Run `[src/project1/main.m]` and `[src/project2/main.m]`.

## Collaboration
Group project (4 LMAC students). My contributions: `[list your specific parts/functions]`. *(Add teammates' names with permission.)*
