# A small library for lesson 071. It is not a lesson: it only defines
# functions, and is meant to be loaded with `source`, not run.

GREETING=${GREETING:-Hello}

greet() {
    echo "$GREETING, ${1:-world}!"
}

farewell() {
    echo "Goodbye, ${1:-world}."
}
