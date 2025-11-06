#! /bin/bash
# Programming and idea by : Iman Homayouni
# GitLab : http://gitlab.homayouni.info/
# Email : iman@homayouni.info
# Last update : Tue, 21 Oct 2025 15:09:59
# Loki-Promtail-Grafana v1.0.0 [main branch]
# ------------------------------------------------------------------------------------------------------- #

# save orig pwd to variable
orig_pwd=$(pwd)

# change directory to temp
cd /tmp/

# download check-root-privilege project
git -c http.sslVerify=false clone https://gitlab.homayouni.info/homayouni/check-root-privilege -b main

# run check-root-privilege script
bash /tmp/check-root-privilege/check-root-privilege.sh &> /dev/null
[ "$?" != "0" ] && echo 'Permission denied. use root user' && exit 1

# download find-os-version project
git -c http.sslVerify=false clone https://gitlab.homayouni.info/homayouni/find-os-version -b main

# run find-os-version script
bash /tmp/find-os-version/find-os-version.sh | grep -i 'noble' &> /dev/null
[ "$?" != "0" ] && echo 'Only noble distribution [Linux Ubuntu 24.04] supported' && exit 1

# back to orig dir
cd "$orig_pwd"

# print some msg on terminal
echo -e  "[>] --------------------------------------------------------------------------------- [<]"
echo -e  "[>] LPG Project [Loki + Promtail + Grafana]"
echo -e  "[>] You need to use nginx-rp project [Nginx reverse proxy] to access to grafana"
echo -e  "[>] You must change domains in docker-compose.yml file"
echo -en "[>] Press enter to continue or use ctrl + c to stop program." ; read null

# check docker installation
which docker &> /dev/null
if [ "$?" != "0" ] ; then
    # update packages and install docker from ubuntu repo
    apt-get update
    apt-get install -y docker-compose
fi

# check docker installation
docker --version 2> /dev/null | grep ubuntu &> /dev/null
if [ "$?" = "0" ] ; then
    # start project
    docker-compose -f docker-compose.yml up -d
else
    # start project
    docker compose -f docker-compose.yml up -d
fi