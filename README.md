# Smart Color Tracker & Classifier (MATLAB)

This project is a real-time computer vision application developed in MATLAB. It utilizes the webcam to detect objects, classify their colors (Red, Green, Blue) based on HSV color space analysis, and track their movement trajectory.

![Project Demo](figures/demo_screenshot.png) 
*(Note: Upload your screenshot to the figures folder to make it appear here)*

## 🚀 Features
* **Real-Time Tracking:** Processes video frames instantly using optimized resolution resizing.
* **Smart Classification:** Automatically decides if an object is Red, Green, or Blue without manual thresholding.
* **Trajectory Plotting:** Draws the path of the moving object on the screen.
* **Robustness:** Uses HSV (Hue, Saturation, Value) color space to be less sensitive to lighting conditions compared to RGB.

## 📂 Project Structure
```text
matlab-project/
├── src/            # Source code (.m files)
├── figures/        # Demo images and screenshots
├── README.md       # Project documentation
└── LICENSE         # MIT License
