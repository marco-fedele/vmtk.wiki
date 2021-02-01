#!/bin/bash

# define your veriables
VMTK_SRC=~/vmtk-marcofedele
VMTK_BUILD=~/vmtk-marcofedele-build
VMTK_REMOTE=origin
VMTK_BRANCH=master
VMTK_CONDA_ENV=vmtk
N_PROC=2
BASH_ALIASES=~/.bashrc     # path to your .bash_aliases or .bashrc


# create and activate conva environment
conda install anaconda-client
conda update conda anaconda-client
conda config --set restore_free_channel true
conda create -n ${VMTK_CONDA_ENV} python=3.6 numpy joblib
conda activate ${VMTK_CONDA_ENV}

# update or clone vmtk-private
if [ -d "${VMTK_SRC}" ]; then
	cd ${VMTK_SRC}
	git checkout ${VMTK_BRANCH}
	git pull ${VMTK_REMOTE} ${VMTK_BRANCH}
	cd -
else
	git clone git@github.com:marco-fedele/vmtk.git --origin ${VMTK_REMOTE} ${VMTK_SRC}
	cd ${VMTK_SRC}
	git checkout ${VMTK_BRANCH}
	cd -
fi

# build vmtk
mkdir -p ${VMTK_BUILD}
cd ${VMTK_BUILD}
rm -rf *
cmake ${VMTK_SRC}
make -j${N_PROC}

# create alias to load vmtk env
ALIAS_LOAD_VMTK="conda activate ${VMTK_CONDA_ENV} && source ${VMTK_BUILD}/Install/vmtk_env.sh"
echo "" >> ${BASH_ALIASES}
echo "# vmtk" >> ${BASH_ALIASES}
echo "alias load${VMTK_CONDA_ENV}='${ALIAS_LOAD_VMTK}'" >> ${BASH_ALIASES}
alias load${VMTK_CONDA_ENV}="${ALIAS_LOAD_VMTK}"

# load vmtk env and set vmtk not to build VTK and ITK each time
load${VMTK_CONDA_ENV}
cmake -DUSE_SYSTEM_ITK=ON -DUSE_SYSTEM_VTK=ON ${VMTK_SRC}
make -j${N_PROC}

