# Installing UE4SS Experimental (*Main Sequence* on Linux / Proton)

This guide covers installing **UE4SS Experimental** for *Main Sequence* (Steam AppID `2487190`) running via Proton on Linux.

## 1. Download UE4SS Experimental
1. Download the latest **Experimental** [release](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/experimental-latest) zip from the official UE4SS GitHub releases page (not the older stable build).  You want the file that starts with **UE4SS_v**.
2. Save the archive into:
   ```text
   ~/Games/MainSequence/downloads/
   ```
3. Extract the file (for example **UE4SS_v4.0.0-86-g5ae7451e.zip**) and then enter that directory and you will see the following:

| :--- |
| `dwmapi.dll` |
| `/ue4ss` |

4. In the Steam Client, right click on Main Sequence and select properties, then Select **Installed Files**, and select the **Browse** button.

5.  Navigate to **Windows/MainSequence/Binaries/Win64/** under the directory in **Step 4**

6.  Copy the **ue4ss/** directory and the **dwmapi.dll** file into the Win64/ directroy .. it will look like this:

![Path](images/Screenshot_20261229_135831.jpg)

7.  Use the ms-link.sh script to install mod directories from **~/Games/MainSequence/mods/** 
