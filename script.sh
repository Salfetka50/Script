#!/bin/bash
pwd ; whoami
echo "Какой запрос выполнить? Выберите цифру:
1. Скачать программу по названию
2. поиск по названию
3. удалить программу
"
read pacm
if [[ $pacm -eq 1 ]]; then
    echo "Вы выбрали скачивание, введите название программы БЕЗ ОШИБОК"
    read scach 
    sudo pacman -S $scach
elif [[ $pacm -eq 2 ]]; then
    echo "Вы выбрали поиск по названию,  напишите предположительное название программы"
    read sear
    sudo pacman -Ss $sear 
elif [[ $pacm -eq 3 ]]; then
    echo "Вы выбрали удвление, напишите название пакета"
    read delr
    sudo pacman -R $delr
else 
    echo "Неверный выбор"
fi
