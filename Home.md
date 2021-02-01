# How to install this vmtk fork on Linux
This instruction should work on debian-based distributions, tested on Ubuntu 20.04.

## Linux packages
Make sure you have installed the following packages:
```
sudo apt install gcc cmake cmake-curses-gui git libgsl-dev libeigen3-dev libxt-dev libgl1-mesa-glx libgl1-mesa-dev libglapi-mesa libosmesa-dev build-essential libtbb2 libtbb-dev
```

## Anaconda
Download and install anaconda for Linux from [this link](https://www.anaconda.com/distribution/#download-section).

## vmtk
Save [this bash script](files/install_vmtk.sh "install_vmtk.sh") as `install_vmtk.sh` and, optionally editing the first lines, run it with the command:
``source install_vmtk.sh``.
This will create a conda environment named _vmtk_ and will add the alias ``loadvmtk`` to your _.bashrc_ file to configure your shell to use vmtk.

Each time you want to use vmtk on a new shell it is sufficient to run the command ``loadvmtk`` and all the vmtk scripts will be available from any locations.

# Update this vmtk fork
1. go to your source directory and run the command ``git pull origin master``
2. go to your build directory and run the command ``loadvmtk && make VMTK``


