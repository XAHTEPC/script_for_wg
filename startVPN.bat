chcp 65001
@echo off
title Настройка сети и VPN
color 0A

echo Шаг 1: Установка IP-адреса 193.232.17.121/24 с шлюзом 193.232.17.2...
netsh interface ip set address "Ethernet" static 193.232.17.120 255.255.255.0 193.232.17.2
echo Готово.
echo.

echo Шаг 2: Ожидание 10 секунд...
timeout /t 10 /nobreak >nul
ipconfig
echo.

echo Шаг 3: Подключение WireGuard конфигурации...
"C:\Program Files\WireGuard\wireguard.exe" /installtunnelservice "C:\Program Files\WireGuard\Data\Configurations\3.conf.dpapi"

echo Конфигурация WireGuard применена.
echo.

echo Шаг 4: Ожидание 5 секунд...
timeout /t 5 /nobreak >nul
echo.

echo Шаг 5: Возврат IP-адреса на 193.232.17.155/24 с шлюзом 193.232.17.2...
netsh interface ip set address "Ethernet" static 193.232.17.155 255.255.255.0 193.232.17.2
echo Готово.
echo.

echo Все действия выполнены успешно!
timeout /t 5
exit