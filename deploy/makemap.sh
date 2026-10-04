#!/bin/bash
SCRIPT=$(realpath $0)
DEPLOY=$(dirname $SCRIPT)
SEED=$(date "+%Y%m%d")
cd $HOME/.factorio/
DIR=$HOME/.factorio/scenarios/JvmguyScenario
BINARY=$HOME/.local/share/Steam/SteamApps/common/Factorio/bin/x64/factorio

DIR=$HOME/factorio-1.1.33/factorio/scenarios/JvmguyScenario
BINARY=$HOME/factorio-1.1.33/factorio/bin/x64/factorio 

#copy deploy config
if [ -e  $DIR/config.lua ] ; then
	echo "no, don't overwrite config.lua"
	exit 0
fi
cp $DEPLOY/real-config.lua $DIR/config.lua

if [ "$1" == "--help" ] ; then
	$BINARY --help
	exit 0
fi
$BINARY \
--map-gen-seed $SEED \
--map-gen-settings $DEPLOY/real-mapgen-settings.json \
--map-settings $DEPLOY/real-map-settings.json \
--start-server-load-scenario JvmguyScenario <<COMMANDS
/seed
/server-save
/quit
COMMANDS

#--until-tick 1
#--scenario2map FactorioScenarioMultiplayerSpawn \
#--create foobar.map

#--start-server-load-scenario FactorioScenarioMultiplayerSpawn \
