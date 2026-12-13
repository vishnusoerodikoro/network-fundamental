#!/bin/bash
hostb curl -m 3 -s http://10.10.0.1 >/dev/null && hostb curl -m 3 -s http://10.10.0.1:8080 >/dev/null
