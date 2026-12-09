#!/bin/zsh

lsof -t -i :4041 -i :4042 | xargs kill