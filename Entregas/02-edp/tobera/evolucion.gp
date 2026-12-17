# Ejecutar con gnuplot desde el directorio que contiene los TSV de FreeFem.
set encoding utf8
set terminal pngcairo size 1500,510 enhanced font 'DejaVu Sans,16'
set output 'evolucion.png'
set datafile separator '\t'
set border 3
set tics nomirror
set grid ytics lc rgb '#d6dbe2'
set multiplot layout 1,2 margins 0.075,0.98,0.15,0.89 spacing 0.10,0.08
set xlabel 'Tiempo (s)'
set title 'Temperatura'
set ylabel 'Temperatura (°C)'
set xrange [0:12]
set yrange [14.9:20.5]
set key top right
plot 'temperatura.tsv' using 1:6 with lines lw 3 lc rgb '#a83d21' title 'Máxima', \
     '' using 1:8 with lines lw 2.5 dt 2 lc rgb '#234d81' title 'Media en la salida'
set title 'Contaminante'
set ylabel 'Concentración máxima'
set xrange [0:9]
set yrange [0.07:2e8]
set logscale y 10
set ytics 1000
set format y '10^{%L}'
plot 'contaminante.tsv' using 1:6 with lines lw 3 lc rgb '#234d81' title 'Máximo en la malla', \
     1 with lines lw 2 dt 2 lc rgb '#a83d21' title 'Umbral C = 1'
unset multiplot
unset output
