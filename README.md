# 🚁 NeuroDrone
> AI-powered autonomous drone navigation using Deep Reinforcement Learning — no GPS required.

![Python](https://img.shields.io/badge/Python-3.6+-blue.svg)
![TensorFlow](https://img.shields.io/badge/TensorFlow-1.13-orange.svg)
![Keras](https://img.shields.io/badge/Keras-2.2.4-red.svg)
![Docker](https://img.shields.io/badge/Docker-supported-blue.svg)
![AirSim](https://img.shields.io/badge/AirSim-1.6.0-green.svg)
![Unreal Engine](https://img.shields.io/badge/Unreal%20Engine-4-black.svg)

---

## 📖 About

NeuroDrone is a research-based simulation environment that enables **intelligent autonomous path navigation for UAVs (drones)** without reliance on GPS. Using visual depth information from a drone-mounted camera, the system makes real-time navigation decisions through deep reinforcement learning.

This project was developed as a **Computer Science Capstone** at **Purdue University Fort Wayne** under the supervision of **Dr. Mohammadreza Hajiarbabi**.


### A Note

NeuroDrone started as a capstone project but quickly became one of the most challenging and rewarding experiences of my CS degree. As someone who worked across the full stack of this project — from setting up the AirSim simulation environment and wiring up the Docker/GPU infrastructure, to implementing the RL agents and processing the depth imaging pipeline — I got a firsthand look at just how different real-world machine learning is from what you read in papers. Reward functions that look clean on paper become humbling fast when your drone decides crashing sideways is an optimal strategy. Getting TD3 to actually converge took far more iteration, debugging, team collaboration than I ever anticipated. Beyond the technical side, this project taught me how to work on a genuinely hard, open-ended problem with a team — managing competing ideas, dividing unfamiliar work, and pushing through the frustrating stretches where nothing works. It's the project I'm most proud of from my time at Purdue, and the one that solidified my interest in pursuing AI more seriously.

<img width="979" height="814" alt="Image" src="https://github.com/user-attachments/assets/fc9fda79-4bac-4dfc-a8cf-b4b1b3097bad" />

### Motivation
Traditional drone navigation relies on GPS, which suffers from:
- Signal unavailability in dense urban or remote environments
- Vulnerability to GPS spoofing attacks

NeuroDrone addresses these limitations by replacing GPS with vision-based deep RL, enabling applications such as drone package delivery in GPS-denied areas, air taxis, and environmental monitoring.

---

## 🧠 Reinforcement Learning Agents

Four RL algorithms were implemented and benchmarked:

| Agent | File | Description |
|-------|------|-------------|
| **TD3-PER** | `td3_per.py` | Twin Delayed DDPG with Prioritized Experience Replay — most advanced agent |
| **RDDPG-PER** | `rddpg_per.py` | Recurrent DDPG with Prioritized Experience Replay |
| **RA2C** | `ra2c.py` | Recurrent Advantage Actor-Critic |
| **RDQN** | `rdqn.py` | Recurrent Deep Q-Network |

Each agent uses a **GRU-based recurrent CNN** to process sequential depth image frames combined with drone velocity, enabling temporal reasoning for smoother navigation decisions.

---

## 🛠️ Tech Stack

| Category | Tools |
|----------|-------|
| **Simulation** | Microsoft AirSim 1.6.0, Unreal Engine 4 |
| **ML Framework** | TensorFlow 1.13, Keras 2.2.4 |
| **Vision** | OpenCV, PIL |
| **Containerization** | Docker (NVIDIA-TensorFlow image) |
| **Language** | Python 3.6+ |

---

## 📐 Coordinate System

All AirSim APIs use the **NED (North-East-Down) coordinate system**:
- `+X` = North, `+Y` = East, `+Z` = Down
- All units in SI (meters)

> Note: This differs from Unreal Engine's internal system where `+Z` is up and units are in centimeters. AirSim handles the conversion automatically. The drone spawns at coordinates `(0, 0, 0)` where the Player Start component is placed in Unreal.

---

## 🐳 Docker Setup (Recommended)

Docker is the recommended setup over virtual environments due to CUDA/GPU configuration complexity.

**1. Install NVIDIA Container Toolkit:**
```bash
sudo apt install nvidia-container-toolkit
```

**2. Restart Docker:**
```bash
sudo systemctl restart docker
```

**3. Configure and build:**

Edit `docker_run.env` to set your preferences:
```env
TO_BUILD_IMAGE=true
IMAGE_NAME=neurodrone_image
```

Then run the helper script:
```bash
./docker_run.sh
```

Or manually build and run:
```bash
# Build
sudo docker build -t <image_name> .

# Run
sudo docker run -it --rm --gpus all --ipc=host \
  --ulimit memlock=-1 --shm-size=1g --network=host \
  --mount type=bind,source="$(pwd)"/src,target=/app/ \
  <image_name> bash
```

**4. Navigate to the mounted app directory inside the container:**
```bash
cd /app/
```

> **Flags explained:**
> - `--gpus all` — enables all available GPUs
> - `--network=host` — required for AirSim/Unreal Engine communication
> - `--shm-size=1g` — increases shared memory for training
> - `--ulimit memlock=-1` — unlocks memory limits for GPU operations

---

## 🐍 Virtual Environment (Not Recommended)

Not recommended — Docker handles CUDA/GPU configuration automatically. If Docker isn't an option, set up a Conda or Python virtualenv and install dependencies:

```bash
pip3 install -r requirements.txt
```

> ⚠️ CUDA for GPU support will need to be configured manually.

---

## 🚀 Running an Agent

After entering the Docker container and navigating to `/app/`, any agent can be run with:

```bash
# Train
python3 td3_per.py

# Play (inference only)
python3 td3_per.py --play --load_model

# Common flags
# --verbose         print step-by-step logs
# --load_model      load previously saved weights
# --play            run in inference mode (no training)
```

---

## 📁 Project Structure

```
neurodrone/
├── src/
│   ├── td3_per.py        # TD3 with Prioritized Experience Replay
│   ├── rddpg_per.py      # Recurrent DDPG with PER
│   ├── ra2c.py           # Recurrent Advantage Actor-Critic
│   ├── rdqn.py           # Recurrent Deep Q-Network
│   ├── airsim_env.py     # AirSim environment wrapper
│   ├── PER.py            # Prioritized Experience Replay memory
│   └── config.py         # Reward configuration
├── Dockerfile
├── docker_run.sh
├── docker_run.env
├── requirements.txt
└── README.md
```

---

## 📦 Updating Dependencies

To regenerate `requirements.txt` from your current environment:
```bash
python3 -m pip freeze > requirements.txt -l
```

---

## 📄 License

This project was developed for academic purposes at Purdue University Fort Wayne. 
