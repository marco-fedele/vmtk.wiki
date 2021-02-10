#!/bin/bash

# optionally modify the following variables
VMTK_SRC=~/vmtk-marcofedele         # path where to clone the github repo
VMTK_BUILD=~/vmtk-marcofedele-build # path where to build vmtk (not nested in VMTK_SRC)
VMTK_CONDA_ENV=vmtk                 # the name of the conda env created for vmtk installation
VMTK_REMOTE=origin		    # remote name
VMTK_BRANCH=master                  # branch of the git repo
N_PROC=2                            # number of cores to be used for the compilation
BASH_ALIASES=~/.bashrc              # path to .bash_aliases or .bashrc where to create the alias loadvmtk


# activate conva environment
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

# set vmtk not to build VTK and ITK each time and build again only vmtk
source ${VMTK_BUILD}/Install/vmtk_env.sh
cmake -DUSE_SYSTEM_ITK=ON -DUSE_SYSTEM_VTK=ON ${VMTK_SRC}
make -j${N_PROC}
cd -
