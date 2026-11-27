#!/bin/bash

if makoctl mode | grep -q "do-not-disturb"; then
    echo '{"text":"󰂛","class":"active","tooltip":"Не беспокоить: включено"}'
else
    echo '{"text":"󰂚","class":"inactive","tooltip":"Не беспокоить: выключено"}'
fi
