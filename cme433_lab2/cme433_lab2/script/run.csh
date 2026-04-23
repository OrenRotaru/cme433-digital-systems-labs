#!/bin/csh

# === variables ===
set tbench_top = top_tb
set vlog_args = script/files.f
set vsim_do = script/sim.do

set foldername = `basename $cwd`

# === handle arguments ===
if ($#argv > 1) then
        echo "Error: Too many arguments."
        echo "Usage: ./run.csh [-c]"
        exit 1
endif

if ($#argv == 1) then
        switch ($argv[1])
                case -c:
                        /bin/rm -fR work modelsim.ini transcript ${foldername}.zip
                        exit 0
                        breaksw
                case -z:
                        pushd ..
                        zip -r "${foldername}.zip" "${foldername}"
                        mv "${foldername}.zip" ${foldername}/
                        popd
                        exit 0
                        breaksw
                default:
                        echo "Error: Unknown argument '$argv[1]'"
                        echo "Usage: ./run.csh [-c | -z]"
                        exit 1
                        breaksw
        endsw
endif


# source /CMC/scripts/mentor.questasim.mentor.questasim.2019.2.csh
# source /CMC/scripts/mentor.questasim.2020.1_1.csh
source /CMC/scripts/siemens.questasim.2022.1_2.csh
# source /CMC/scripts/siemens.questasim.2024.1.csh

if (! -e work) then
        echo CME435\: Creating work library...
        vlib work
endif

# vlog commands
echo CME435\: Compiling...
vlog -f $vlog_args


# vsim command here
echo CME435\: Running simulation...
vsim -c $tbench_top -do $vsim_do

