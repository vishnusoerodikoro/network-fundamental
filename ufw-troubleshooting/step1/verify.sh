#!/bin/bash
fc curl -m 3 -s http://10.10.0.1 >/dev/null && fc curl -m 3 -s http://10.10.0.1:8080 >/dev/null
