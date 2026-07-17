# Gaussian Mixture Model (GMM) using EM Algorithm in R

## Project Overview

This project implements the **Gaussian Mixture Model (GMM)** using the **Expectation-Maximization (EM) Algorithm** from scratch in R. The objective is to cluster data points generated from two Gaussian distributions by estimating the parameters of each distribution iteratively. The project does not use any machine learning libraries, making it useful for understanding the internal working of the EM algorithm.

---

# Objective

- Generate a synthetic dataset with two Gaussian clusters.
- Implement the Gaussian Mixture Model from scratch.
- Estimate mixing coefficients, means, and covariance matrices using the EM Algorithm.
- Assign data points to their most probable clusters.
- Visualize the clustering results and convergence of the algorithm.

---

# Software Requirements

- R (Version 4.0 or above)
- RStudio (Recommended)

---

# Project Structure

```
Project Folder
│
├── gmm_em_algorithm.R
├── synthetic_data.csv
├── Output
│   ├── final_clusters.png
│   └── log_likelihood.png
└── README.md
```

---

# Dataset

The dataset is generated automatically within the program.

**Total Samples:** 200

**Features:**
- X1
- X2

The dataset consists of two Gaussian distributions with different means and covariance matrices.

---

# Algorithm Used

**Gaussian Mixture Model (GMM)**

Optimization Method:

**Expectation-Maximization (EM) Algorithm**

---

# Project Process

## Step 1: Generate Dataset

The program generates two Gaussian distributions, each containing 100 data points. These two datasets are combined into one dataset containing 200 samples and saved as **synthetic_data.csv**.

---

## Step 2: Initialize Parameters

Initially, the algorithm randomly selects cluster means from the dataset. Equal mixing coefficients (0.5, 0.5) are assigned, and covariance matrices are initialized using the dataset variance.

---

## Step 3: Compute Gaussian Density

A Gaussian Probability Density Function is implemented to calculate the probability of each data point belonging to each Gaussian distribution.

---

## Step 4: Expectation Step (E-Step)

Using the current parameter values, the algorithm calculates the responsibility (probability) of each Gaussian component for every data point. These probabilities indicate the likelihood of a point belonging to each cluster.

---

## Step 5: Maximization Step (M-Step)

The responsibilities computed in the E-Step are used to update:

- Mixing Coefficients
- Cluster Means
- Covariance Matrices

These updated values improve the model parameters.

---

## Step 6: Run EM Algorithm

The E-Step and M-Step are repeated iteratively. After every iteration, the Log Likelihood is calculated. The algorithm stops when the change in Log Likelihood becomes smaller than the predefined tolerance value or when the maximum number of iterations is reached.

---

## Step 7: Calculate Log Likelihood

The Log Likelihood measures how well the model fits the dataset. Its value should increase with each iteration until convergence.

---

## Step 8: Assign Final Clusters

Each data point is assigned to the cluster having the highest responsibility value.

---

## Step 9: Visualization

The program generates two output graphs.

### Final Clusters

Displays the clustered data points along with the estimated cluster centers.

Output File:

```
Output/final_clusters.png
```

### Log Likelihood Curve

Shows how the Log Likelihood increases and converges during the EM iterations.

Output File:

```
Output/log_likelihood.png
```

---

# Output Files

| File Name | Description |
|------------|-------------|
| synthetic_data.csv | Generated dataset |
| final_clusters.png | Final clustered data |
| log_likelihood.png | EM convergence graph |

---

# Results

After convergence, the program displays:

- Mixing Coefficients
- Estimated Cluster Means
- Covariance Matrices
- Total Number of Data Points
- Number of Clusters
- Number of EM Iterations
- Final Log Likelihood

---

# Advantages

- Performs probabilistic clustering.
- Handles overlapping clusters effectively.
- Estimates covariance for each cluster.
- More flexible than K-Means clustering.

---

# Applications

- Customer Segmentation
- Image Segmentation
- Medical Diagnosis
- Pattern Recognition
- Speech Recognition
- Anomaly Detection

---

# Conclusion

This project successfully demonstrates the implementation of the Gaussian Mixture Model using the Expectation-Maximization Algorithm in R. Starting from synthetic data generation, the algorithm iteratively estimates the model parameters through the E-Step and M-Step until convergence. The final cluster visualization and Log Likelihood graph confirm that the algorithm accurately identifies the underlying Gaussian distributions. This implementation provides a clear understanding of probabilistic clustering without relying on external machine learning libraries.

#output:
<img width="800" height="600" alt="WhatsApp Image 2026-07-17 at 9 19 21 PM" src="https://github.com/user-attachments/assets/9edf0eb7-d16a-4ff3-8a46-cf1e9cd65f64" />
<img width="800" height="600" alt="WhatsApp Image 2026-07-17 at 9 19 21 PM (1)" src="https://github.com/user-attachments/assets/4e2f1114-f800-41b0-ba57-af127b9b0740" />
