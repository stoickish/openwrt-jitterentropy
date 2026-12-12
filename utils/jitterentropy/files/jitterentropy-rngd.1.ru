.\" Copyright (c) 2017 - 2026 by Stephan Mueller (smueller@chronox.de)
.\"
.\" Permission is granted to make and distribute verbatim copies of this
.\" manual provided the copyright notice and this permission notice are
.\" preserved on all copies.
.\"
.\" Permission is granted to copy and distribute modified versions of this
.\" manual under the conditions for verbatim copying, provided that the
.\" entire resulting derived work is distributed under the terms of a
.\" permission notice identical to this one.
.\"
.\" Formatted or processed versions of this manual, if unaccompanied by
.\" the source, must acknowledge the copyright and authors of this work.
.\" License.
.\"
.\" Russian translation of jitterentropy-rngd(1), version 1.3.2.
.TH JITTERENTROPY-RNGD 1  2017-02-11
.SH NAME
jitterentropy-rngd \- демон генератора случайных чисел на джиттере ЦП
.SH СИНТАКСИС
.B jitterentropy-rngd
[\fI\,ОПЦИЯ\/\fR]
.SH ОПИСАНИЕ
Приложение
.I jitterentropy-rngd
предоставляет источник хорошей энтропии, собирая джиттер времени
выполнения ЦП. Собранная энтропия внедряется в устройство
.IR /dev/random
ядра Linux с помощью ioctl
.IR RNDADDENTROPY,
описанного в \fBrandom\fR(4).
.LP
Энтропия джиттера времени выполнения ЦП усиливается генератором
случайных чисел на джиттере ЦП (CPU Jitter Random Number Generator).
Генератор случайных чисел на джиттере ЦП использует джиттер времени
выполнения ЦП для порождения потока битов, который проходит
различные статистические проверки, подтверждающие случайность
потока битов.
.LP
Генератор случайных чисел на джиттере ЦП одинаково хорошо работает
как в виртуализированных средах, так и на «чистом железе» при
наличии таймера высокого разрешения, предоставляемого функцией
.BR clock_gettime ().
Текущий источник времени можно проверить, прочитав файл
.IR /sys/devices/system/clocksource/clocksource0/current_clocksource .
Если источник времени необходимо изменить, в файл
.IR current_clocksource
можно записать один из доступных источников времени, перечисленных
в файле
.IR /sys/devices/system/clocksource/clocksource0/available_clocksource ;
ядро немедленно переключит используемые часы.
.LP
Генератор случайных чисел на джиттере ЦП безусловно внедряет 256 бит
энтропии в ядро Linux во время запуска, прежде чем стать демоном.
Поэтому, когда вызов
.IR jitterentropy-rngd
завершается, ядро Linux уже получило как минимум 256 бит энтропии.
Читателю следует учесть, что ядро Linux выполняет операцию
планирования во время внедрения данных, поэтому сразу после запуска
.IR jitterentropy-rngd
ядро может по-прежнему сообщать о недостатке энтропии для
.IR /dev/urandom .
.LP
Кроме того,
.IR jitterentropy-rngd
безусловно внедряет 256 бит энтропии каждые 10 минут, независимо
от того, есть ли в ядре достаточно энтропии.
.LP
При вызове
.IR jitterentropy-rngd
поддерживаются следующие опции:
.TP
\fB\-v\fR, \fB\-\-verbose\fR
включить подробный режим работы демона. Многократное использование
опции увеличивает подробность. Использование этой опции означает,
что
.IR jitterentropy-rngd
не будет становиться демоном (работает на переднем плане).
.TP
\fB\-p\fR, \fB\-\-pid\fR [\fI\,ФАЙЛ\/\fR]
создать PID-файл в указанном месте.
.TP
\fB\-h\fR, \fB\-\-help\fR
отобразить справку.
.TP
\fB\-\-version\fR
вывести номер версии
.IR jitterentropy-rngd .
.TP
\fB\-s\fR, \fB\-\-sp800-90b\fR
включить специальную стратегию внедрения энтропии в устройство
ядра /dev/random, гарантирующую, что ChaCha20 DRNG за /dev/random
получает 256 бит энтропии согласно SP800-90B.
.TP
\fB\-f\fR, \fB\-\-flags\fR [\fI\,ФЛАГИ\/\fR]
позволяет указать значение флагов, документированное в
.IR jitterentropy(3),
при выделении Jitter RNG.
.TP
\fB\-o\fR, \fB\-\-osr\fR [\fI\,OSR\/\fR]
позволяет указать частоту передискретизации (OSR), документированную
в
.IR jitterentropy(3),
при выделении Jitter RNG.
.TP
\fB\-\-status\fR
вывести состояние Jitter RNG из API библиотеки
.IR jitterentropy(3),
функции
.IR jent_status .
Чтобы этот вывод был полезным, все остальные параметры должны быть
такими же, как при рабочем вызове демона.
.TP
\fB\-\-exit-on-error\fR
завершать работу демона при любой ошибке (код возврата отрицателен
и равен errno). Это позволяет внешнему монитору, такому
как procd в OpenWrt, перезапустить демон при фатальной ошибке.
.PP
.SH ЗАМЕЧАНИЯ
.IR jitterentropy-rngd
не выполняет запись в какие-либо объекты файловой системы.
Поэтому его можно запускать в файловой системе, смонтированной
только для чтения.
.LP
Порождаемый
.IR jitterentropy-rngd
поток случайных битов считается обладающей полной энтропией.
.PP
.SH СМОТРИ ТАКЖЕ
\fBrandom\fR(4)
\fBclock_gettime\fR(2)
