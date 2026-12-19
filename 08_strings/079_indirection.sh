#!/usr/bin/env bash
# 079: Indirection: a variable named by another
#
# ${!name} is the value of the variable whose NAME is stored in name. And
# ${!prefix@} lists the names of all variables that start with prefix. To
# assign through a name, use printf -v (lesson 080) or a nameref (section 7).
#
# Run: ./run 79

fruit="apple"
which="fruit"
echo "$which"          # fruit
echo "${!which}"       # apple: the value of $fruit

# Looking up settings by building their names.
config_host="localhost"
config_port="8080"
for key in host port; do
    var="config_$key"
    echo "$key = ${!var}"
done

# All variables whose names start with config_, sorted by name.
echo "${!config_*}"    # config_host config_port
for var in "${!config_@}"; do
    echo "$var holds ${!var}"
done

# echo "${!missing}"   # PITFALL: error "missing: invalid indirect expansion", and echo prints nothing

# TRY IT: set config_user=ada and run the lesson again.
