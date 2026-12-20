# Particle-Swarm-Optimization
```
+------------------------------------------------------------------+
|     Version     |                     Content                    |
+------------------------------------------------------------------+
|  V1.00.20260801 |  initial release for PSO                       |
|  V1.01.20261220 |  add Docker support (Windows / Linux)          |
+------------------------------------------------------------------+
```
## Introduction
Particle Swarm Optimization (PSO) is a population-based optimization algorithm inspired by swarm intelligence, which searches for optimal solutions through iterative particle updates.  

### Features  
* Hybrid PSO: C core with Python interface  
* Cost function: ZNCC (Zero-mean Normalized Cross-Correlation) based image matching for position evaluation
* Cross-platform: runs natively on Windows, or on any OS through Docker
> This project demonstrates target point displacement estimation using a high-efficiency and accurate PSO algorithm.

## Example
Estimate target point displacement between reference and deformed images.
```
Target point(x,y) = (426,320)
```
### Image
* reference image  
<img src="image/img1.jpg" width="80%" alt="reference image">  

* deformed image (x:+5, y:+5) 
<img src="image/img1_shefted_5_5.jpg" width="80%" alt="deformed image">  

## How to run

### Method 1: Docker (recommended)
No need to install Python, GCC or any package. The environment is fixed in the `Dockerfile`
(Debian 13 + Python 3.12 + GCC, `numpy==2.5.5`, `opencv-python-headless==5.1.0.95`).

**Requirements**
* [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows / macOS) or Docker Engine (Linux)

**Steps**
```shell
# 1. Get the code
git clone <>
cd Particle_Swarm_Optimization

# 2. Build the image (compiles the C library inside the container)
docker build -t pso .

# 3. Run
docker run --rm pso
```
* `-t pso`: name the image `pso`
* `--rm`: remove the container after it finishes

### Method 2: Native on Windows
**Requirements**
* Windows 11
* MinGW GCC (MSYS2)
* Python 3.13.3

**Steps**
```shell
# Install Python packages
pip install -r requirements.txt

# Build
mingw32-make all

# Run
python .\run_PSO.py
```

## Result  
```
Result: x=5.006, y=4.989, coefficient=0.998
```