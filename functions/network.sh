#!/bin/bash

myip() {
    curl -s ifconfig.me
}

pingtest() {
    ping -c 4 "$1"
}