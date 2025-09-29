# 📘 Projets de Calcul Numérique

Ce dépôt contient deux projets illustrant la résolution numérique d’**équations aux dérivées partielles (EDP) en 1D** à l’aide des **différences finies**.  
Les deux études sont indépendantes :  
- **Projet 1** : Équation de Poisson 1D avec maillage non uniforme.  
- **Projet 2** : Équation d’advection 1D et analyse de stabilité.  

---

## 🚩 Projet 1 : Équation de Poisson 1D (bords de Dirichlet, maillage non uniforme)

### 🔹 Description
On considère l’équation :
\[
- u''(x) = f(x), \quad x \in (0,1), \quad u(0)=u(1)=0
\]

Ce projet illustre la mise en œuvre pratique de la discrétisation par différences finies sur un **maillage non uniforme**.

### 🔹 Tâches
- Définition du problème et de la solution exacte de référence.  
- Mise en place d’un **maillage non uniforme** (deux pas différents).  
- Construction de la **matrice du système** et du **second membre**.  
- Résolution numérique du système linéaire.  
- Calcul de l’**erreur relative** par rapport à la solution exacte.  
- Étude de la **convergence** pour différents raffinements de maillage.  
- (Optionnel) Visualisation des solutions numérique et exacte.  

### 🔹 Outils
- MATLAB  

---

## 🚩 Projet 2 : Équation d’Advection 1D (Analyse de stabilité)

### 🔹 Description
On considère l’équation :
\[
\frac{\partial u}{\partial t} + c \frac{\partial u}{\partial x} = 0, \quad x \in [0,1[
\]

L’objectif est d’étudier et comparer différentes **méthodes numériques** pour la résolution de cette EDP.

### 🔹 Tâches
- **Modélisation du problème**  
  - Définition d’un problème aux limites sur l’intervalle [0,1[.  
  - Choix d’une **solution exacte connue** pour validation.  
  - Détermination du **terme source** associé.  

- **Discrétisation numérique**  
  - Découpage de l’intervalle en points de grille.  
  - Approximation des dérivées par **différences finies**.  
  - Construction du système discret.  

- **Assemblage et Résolution**  
  - Mise en place de la matrice et du second membre.  
  - Prise en compte des conditions aux limites.  
  - Résolution avec un **solveur linéaire direct**.  

- **Validation et Analyse**  
  - Comparaison entre solution numérique et exacte.  
  - Visualisation par superposition des courbes.  
  - Calcul de l’erreur et étude de convergence.  
  - Représentation graphique de l’erreur en **log-log**.  

### 🔹 Outils
- MATLAB / Scilab  

