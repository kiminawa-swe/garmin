[github_readme.md](https://github.com/user-attachments/files/36070586/github_readme.md)
# UTM Campus Shuttle Tracker (Garmin Connect IQ)

A lightweight, glanceable Garmin Connect IQ widget built in **Monkey C** for the **Garmin Forerunner 55** (and compatible API Level 3.2+ devices). It provides real-time countdowns to the next Universiti Teknologi Malaysia (UTM) campus shuttle bus across all **C** and **E** routes.

---

## Features
<img width="293" height="383" alt="garmin_layout_bus_tracker" src="https://github.com/user-attachments/assets/6101e35e-8aab-4c5d-a6a5-344f43cc6fbc" />

<img width="289" height="386" alt="2nd garmin layout" src="https://github.com/user-attachments/assets/141dc0f2-6909-4659-a052-6b64c1839470" />

<img width="291" height="380" alt="3rd garmin layout" src="https://github.com/user-attachments/assets/7b7b7c8c-2e3c-4f73-8e33-e01f5117d3bc" />



* **Glance & Full-Screen Widget Views:** Quickly check the next bus departure and countdown directly from your watch's widget glance loop, or open the full view for detailed route descriptions.
* **Complete UTM Route Coverage:**
  * **Bus C1, C2, C3:** Departures from Kolej 9/10 and Center Point (CP).
  * **Bus E1 – E6:** Departures from KDOJ and Cluster (T02), including night services (`E6 Night` via CP FABU).
* **Automatic Weekend Mode:** Automatically detects Saturday and Sunday (`day_of_week` 7 & 1) and switches to the dedicated weekend shuttle schedule (`E1` & `E2` between KDOJ and Kolej 9/10).
* **Friday Prayer Break Handling:** Automatically skips **Bus C** departures during the Friday prayer window (`12:40 PM – 2:00 PM`) so you never get misleading countdowns.
* **Memory-Optimized Architecture:** Designed specifically to run smoothly within the Forerunner 55's **64 KB RAM** limit by encoding all timetable data as compact integer arrays (minutes past midnight).

---

## Controls (Forerunner 55)

| Button | Action |
| :--- | :--- |
| **UP** | Cycle to the previous bus route / stop |
| **DOWN** | Cycle to the next bus route / stop |
| **BACK** | Exit widget back to the watch face |

---

## Project Structure

```text
├── manifest.xml                 # App metadata, device targets (fr55), and permissions
├── resources/
│   └── drawables/
│       └── launcher_icon.svg    # App launcher icon
└── source/
    ├── ShuttleApp.mc            # Application entry point & Glance/View initialization
    └── garminView.mc            # UI rendering, button delegate, route schedules, and countdown math
```

---

## Getting Started & Building Locally

### Prerequisites
* [Visual Studio Code](https://code.visualstudio.com/) with the **Monkey C** extension by Garmin
* [Garmin Connect IQ SDK Manager](https://developer.garmin.com/connect-iq/sdk/) (with SDK & Forerunner 55 device files downloaded)
* **OpenJDK 17** (or compatible JDK required by the Connect IQ compiler)
* A Garmin Developer Key (generated via VS Code: `Monkey C: Generate a Developer Key`)

### Running in the Simulator
1. Clone this repository and open the folder in VS Code.
2. Press `Ctrl + Shift + P` (or `Cmd + Shift + P` on macOS) and select **`Monkey C: Run`**.
3. Choose **Forerunner 55 (`fr55`)** as the target device.

### Installing on Your Watch
* **Sideload via USB:**
  1. Run **`Monkey C: Build for Device`** in VS Code and select `fr55` to generate a `.prg` file.
  2. Connect your watch via USB, copy the `.prg` file into the `GARMIN\APPS` folder, and safely eject.
* **Export for Connect IQ Store:**
  1. Run **`Monkey C: Export Project`** in **Release** mode to generate a signed `.iq` package.
  2. Upload the `.iq` file to the [Connect IQ Developer Dashboard](https://apps.garmin.com/developer/dashboard).

---

## Customizing Bus Timetables

All schedules in `source/garminView.mc` are stored as integers representing **minutes past midnight** to minimize RAM usage:

$$\text{Total Minutes} = (\text{Hour}_{24\text{h}} \times 60) + \text{Minute}$$

For example, `7:30 AM` is `450` ($7 \times 60 + 30$), and `5:00 PM` (`17:00`) is `1020` ($17 \times 60$). Update the `:times` arrays inside `getActiveRoutes()` whenever semester shuttle timetables change.

---

## License

This project is open-source and available under the [MIT License](LICENSE).
